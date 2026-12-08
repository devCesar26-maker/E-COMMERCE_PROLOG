% ==============================================================================
% TECHMART - MANIPULACAO DINAMICA DE PREFERENCIAS
% Responsavel: Integrante 2
% ==============================================================================
% Contrato da Base de Dados (ja carregado pelo main.pl):
%   usuario(NomeDoUsuario, ListaDePreferencias).  -> Predicado dinamico
%   produto(NomeProduto, Categoria, ListaTags).   -> Predicado estatico
%
% Tarefas a implementar neste arquivo:
%   1. cadastrar_usuario(Usuario, Preferencias)     -> usando assertz/1
%   2. cadastrar_usuario_vip(Usuario, Preferencias) -> usando asserta/1
%   3. adicionar_preferencia(Usuario, NovaPref)     -> retract + lista + assertz
%   4. remover_preferencia(Usuario, PrefRemovida)   -> retract + lista + assertz
% ==============================================================================