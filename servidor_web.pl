% ==============================================================================
% TECHMART - SERVIDOR WEB E API JSON (SWI-PROLOG NATIVO)
% Modulo opcional de criatividade para interface grafica no navegador
% ==============================================================================
:- use_module(library(http/thread_httpd)).
:- use_module(library(http/http_dispatch)).
:- use_module(library(http/http_json)).
:- use_module(library(http/http_parameters)).
:- use_module(library(http/http_files)).

% Rotas da aplicacao
:- http_handler(root(.), servir_pagina, []).
:- http_handler(root('api/estado'), api_estado, []).
:- http_handler(root('api/cadastrar'), api_cadastrar, []).
:- http_handler(root('api/adicionar'), api_adicionar, []).
:- http_handler(root('api/remover'), api_remover, []).
:- http_handler(root('api/simular'), api_simular, []).

% Inicia o servidor na porta 8080 (ou outra porta informada)
iniciar_servidor :-
    iniciar_servidor(8080).

iniciar_servidor(Porta) :-
    http_server(http_dispatch, [port(Porta)]),
    nl,
    format('Servidor TechMart ativo em: http://localhost:~w~n', [Porta]),
    write('Abra esse endereco no navegador. Para parar, use: parar_servidor.'), nl, nl.

parar_servidor :-
    parar_servidor(8080).

parar_servidor(Porta) :-
    http_stop_server(Porta, []),
    write('Servidor TechMart encerrado.'), nl.

% Serve o arquivo index.html
servir_pagina(Request) :-
    http_reply_file('index.html', [], Request).

% GET /api/estado?usuario=maria
api_estado(Request) :-
    http_parameters(Request, [usuario(Usuario, [atom, default(maria)])]),
    ( usuario(Usuario, Prefs) ->
        true
    ;   Prefs = []
    ),
    findall(
        _{nome: P, categoria: Cat, tags: Tags},
        ( recomendar(Usuario, P), produto(P, Cat, Tags) ),
        Recs
    ),
    findall(
        _{nome: P, categoria: Cat, tags: Tags},
        ( recomendar_exclusivo(Usuario, P), produto(P, Cat, Tags) ),
        Exclusivos
    ),
    findall(U, usuario(U, _), Usuarios),
    reply_json_dict(_{
        ok: true,
        usuario: Usuario,
        usuarios: Usuarios,
        preferencias: Prefs,
        recomendados: Recs,
        exclusivos: Exclusivos
    }).

% POST /api/cadastrar
% { "usuario": "carlos", "preferencias": ["android", "tablets"], "vip": true }
api_cadastrar(Request) :-
    http_read_json_dict(Request, Dados),
    get_dict(usuario, Dados, UsuarioStr),
    get_dict(preferencias, Dados, PrefsRaw),
    get_dict(vip, Dados, Vip),
    normalize_space(atom(Usuario), UsuarioStr),
    findall(PrefAtom,
            ( member(P, PrefsRaw),
              normalize_space(atom(PrefAtom), P),
              PrefAtom \== ''
            ),
            Prefs),
    ( Usuario == '' ->
        reply_json_dict(_{ok: false, mensagem: 'Informe um nome de usuario valido.'})
    ; usuario(Usuario, _) ->
        format(atom(Msg), 'O usuario "~w" ja esta cadastrado.', [Usuario]),
        reply_json_dict(_{ok: false, mensagem: Msg})
    ; Vip == true ->
        cadastrar_usuario_vip(Usuario, Prefs),
        format(atom(Msg), 'Usuario VIP "~w" cadastrado no TOPO da base (asserta)!', [Usuario]),
        reply_json_dict(_{ok: true, usuario: Usuario, mensagem: Msg})
    ;   cadastrar_usuario(Usuario, Prefs),
        format(atom(Msg), 'Usuario "~w" cadastrado no FINAL da base (assertz)!', [Usuario]),
        reply_json_dict(_{ok: true, usuario: Usuario, mensagem: Msg})
    ).

% POST /api/adicionar  { "usuario": "maria", "preferencia": "tablets" }
api_adicionar(Request) :-
    http_read_json_dict(Request, Dados),
    get_dict(usuario, Dados, UsuarioStr),
    get_dict(preferencia, Dados, PrefStr),
    atom_string(Usuario, UsuarioStr),
    normalize_space(atom(Pref), PrefStr),
    ( Pref == '' ->
        reply_json_dict(_{ok: false, mensagem: 'Digite uma preferencia valida.'})
    ; ( adicionar_preferencia(Usuario, Pref) ->
          format(atom(Msg), 'Preferencia "~w" adicionada para ~w (retract + assertz).', [Pref, Usuario]),
          reply_json_dict(_{ok: true, mensagem: Msg})
      ;   format(atom(Msg), 'Nao foi possivel adicionar "~w" (ja existe ou usuario invalido).', [Pref]),
          reply_json_dict(_{ok: false, mensagem: Msg})
      )
    ).

% POST /api/remover  { "usuario": "maria", "preferencia": "tablets" }
api_remover(Request) :-
    http_read_json_dict(Request, Dados),
    get_dict(usuario, Dados, UsuarioStr),
    get_dict(preferencia, Dados, PrefStr),
    atom_string(Usuario, UsuarioStr),
    atom_string(Pref, PrefStr),
    ( remover_preferencia(Usuario, Pref) ->
        format(atom(Msg), 'Preferencia "~w" removida de ~w (retract + assertz).', [Pref, Usuario]),
        reply_json_dict(_{ok: true, mensagem: Msg})
    ;   format(atom(Msg), 'Preferencia "~w" nao encontrada no perfil de ~w.', [Pref, Usuario]),
        reply_json_dict(_{ok: false, mensagem: Msg})
    ).

% POST /api/simular
api_simular(_Request) :-
    with_output_to(atom(Log), simular_historia),
    reply_json_dict(_{
        ok: true,
        log: Log
    }).