% ==============================================================================
% TECHMART - MOTOR DE RECOMENDACAO, SIMULACAO E INTERFACE
% Responsavel: Integrante 3
% ==============================================================================
% Contrato disponivel:
%   Fatos: usuario(Nome, ListaPrefs) e produto(Nome, Categoria, ListaTags)
%   Tags padronizadas: camera_alta_resolucao, android, tablets,
%                      automacao_residencial, seguranca_residencial
%   Do manipulacao.pl: adicionar_preferencia/2 e remover_preferencia/2
%
% Predicados deste arquivo:
%   1. recomendar(Usuario, Produto)           -> cruza preferencias e tags (member/2)
%   2. recomendar_exclusivo(Usuario, Produto) -> atende a todas as preferencias
%   3. simular_historia/0                     -> executa passos de Maria e Joao
%   4. menu/0                                 -> menu interativo (read/1 e write/1)
% ==============================================================================


% ------------------------------------------------------------------------------
% 1. Recomendacao principal: o produto tem pelo menos uma preferencia do usuario
% ------------------------------------------------------------------------------
% O once/1 impede que o mesmo produto apareca repetido quando ele combina
% com mais de uma preferencia.
recomendar(Usuario, Produto) :-
    usuario(Usuario, Preferencias),
    produto(Produto, _, Tags),
    once(( member(Preferencia, Preferencias),
           member(Preferencia, Tags) )).


% ------------------------------------------------------------------------------
% 2. Recomendacao avancada: o produto atende a TODAS as preferencias
% ------------------------------------------------------------------------------
recomendar_exclusivo(Usuario, Produto) :-
    usuario(Usuario, Preferencias),
    Preferencias \== [],
    produto(Produto, _, Tags),
    forall(member(Preferencia, Preferencias),
           member(Preferencia, Tags)).


% ------------------------------------------------------------------------------
% Exibicao na tela
% ------------------------------------------------------------------------------
mostrar_perfil(Usuario) :-
    usuario(Usuario, Preferencias),
    write('Preferencias de '), write(Usuario), write(': '),
    write(Preferencias), nl.

mostrar_recomendacoes(Usuario) :-
    findall(Produto, recomendar(Usuario, Produto), Produtos),
    write('Recomendados:'), nl,
    mostrar_lista(Produtos).

mostrar_exclusivos(Usuario) :-
    findall(Produto, recomendar_exclusivo(Usuario, Produto), Produtos),
    write('Atendem a TODAS as preferencias:'), nl,
    mostrar_lista(Produtos).

mostrar_lista([]) :-
    write('  (nenhum produto encontrado)'), nl.
mostrar_lista([Primeiro|Resto]) :-
    forall(member(Produto, [Primeiro|Resto]),
           ( write('  - '), write(Produto), nl )).

mostrar_tudo(Usuario) :-
    mostrar_perfil(Usuario),
    mostrar_recomendacoes(Usuario),
    mostrar_exclusivos(Usuario),
    nl.


% ------------------------------------------------------------------------------
% 3. Simulacao da historia de Maria e Joao
% ------------------------------------------------------------------------------
simular_historia :-
    restaurar_perfis_iniciais,
    nl, write('===== 1. Maria e Joao acessam o TechMart ====='), nl, nl,
    mostrar_tudo(maria),
    mostrar_tudo(joao),
    write('===== 2. Maria quer explorar tablets ====='), nl, nl,
    adicionar_preferencia(maria, tablets),
    mostrar_tudo(maria),
    write('===== 3. Joao quer dispositivos de seguranca ====='), nl, nl,
    adicionar_preferencia(joao, seguranca_residencial),
    mostrar_tudo(joao),
    write('===== Fim da historia ====='), nl.

% Volta Maria e Joao ao estado inicial, para a simulacao poder ser repetida.
restaurar_perfis_iniciais :-
    retractall(usuario(maria, _)),
    retractall(usuario(joao, _)),
    assertz(usuario(maria, [camera_alta_resolucao, android])),
    assertz(usuario(joao, [automacao_residencial])).


% ------------------------------------------------------------------------------
% 4. Menu interativo (toda entrada deve terminar com ponto. Ex: 1.  ou  maria.)
% ------------------------------------------------------------------------------
menu :-
    nl,
    write('========== TECHMART =========='), nl,
    write('1. Ver perfil'), nl,
    write('2. Ver recomendacoes'), nl,
    write('3. Recomendacoes exclusivas (todas as preferencias)'), nl,
    write('4. Adicionar preferencia'), nl,
    write('5. Remover preferencia'), nl,
    write('6. Simular historia (reinicia Maria e Joao)'), nl,
    write('0. Sair'), nl,
    ler('Opcao (termine com ponto): ', Opcao),
    tratar_opcao(Opcao).

% Le um termo; se a digitacao for invalida, devolve o atomo "invalido".
ler(Mensagem, Valor) :-
    write(Mensagem),
    flush_output,
    catch(read(Valor), error(syntax_error(_), _), Valor = invalido).

% end_of_file acontece quando a entrada e encerrada (Ctrl+D / Ctrl+Z).
tratar_opcao(Opcao) :-
    ( Opcao == 0 ; Opcao == end_of_file ),
    !,
    write('Ate logo!'), nl.
tratar_opcao(Opcao) :-
    ( executar(Opcao) -> true ; write('Opcao ou entrada invalida.'), nl ),
    menu.

executar(Opcao) :-
    Opcao == 1, !,
    ler_usuario(Usuario),
    mostrar_perfil(Usuario).
executar(Opcao) :-
    Opcao == 2, !,
    ler_usuario(Usuario),
    mostrar_recomendacoes(Usuario).
executar(Opcao) :-
    Opcao == 3, !,
    ler_usuario(Usuario),
    mostrar_exclusivos(Usuario).
executar(Opcao) :-
    Opcao == 4, !,
    ler_usuario(Usuario),
    ler_preferencia(Preferencia),
    adicionar_preferencia(Usuario, Preferencia),
    mostrar_perfil(Usuario).
executar(Opcao) :-
    Opcao == 5, !,
    ler_usuario(Usuario),
    ler_preferencia(Preferencia),
    remover_preferencia(Usuario, Preferencia),
    mostrar_perfil(Usuario).
executar(Opcao) :-
    Opcao == 6,
    simular_historia.

% Falha (com aviso) se o nome nao for de um usuario cadastrado.
ler_usuario(Usuario) :-
    ler('Usuario (ex: maria.): ', Usuario),
    (   atom(Usuario), usuario(Usuario, _)
    ->  true
    ;   write('Usuario nao encontrado.'), nl,
        fail
    ).

ler_preferencia(Preferencia) :-
    ler('Preferencia (ex: tablets.): ', Preferencia),
    atom(Preferencia).
