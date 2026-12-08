% TECHMART - MANIPULACAO DINAMICA DE PREFERENCIAS
% Responsavel: Integrante 2

%% Cadastra o usuario comum no final da base usando assertz
cadastrar_usuario(Usuario, Preferencias) :-
    assertz(usuario(Usuario, Preferencias)).

%% Cadastra o usuario VIP no inicio da base usando asserta
cadastrar_usuario_vip(Usuario, Preferencias) :-
    asserta(usuario(Usuario, Preferencias)).

%Adiciona mais uma preferência em determinado usuário
adicionar_preferencia(Usuario, NovaPref) :-
    usuario(Usuario, Preferencias),
    \+ member(NovaPref, Preferencias),
    append(Preferencias, [NovaPref], NovaLista),
    retract(usuario(Usuario, Preferencias)),
    assertz(usuario(Usuario, NovaLista)).

%Remove uma preferência do usuário
remover_preferencia(Usuario, PrefRemovida) :-
    usuario(Usuario, Preferencias),
    selectchk(PrefRemovida, Preferencias, NovaLista),
    retract(usuario(Usuario, Preferencias)),
    assertz(usuario(Usuario, NovaLista)).