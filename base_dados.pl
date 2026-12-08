% TECHMART - BASE DE CONHECIMENTO E CATÁLOGO INICIAL

% 1. Declaração de Predicados Dinâmicos

:- dynamic usuario/2. 


% 2. Catálogo de produtos do TechMart
% Estrutura: produto(NomeProduto, Categoria, ListaCaracteristicas). 

% Smartphones
produto('Galaxy S24 Ultra', smartphone, [camera_alta_resolucao, android, tela_amoled, caneta_spen]).
produto('Pixel 9 Pro', smartphone, [camera_alta_resolucao, android, inteligencia_artificial]).
produto('iPhone 16 Pro', smartphone, [camera_alta_resolucao, ios, titanio]).
produto('Moto G85', smartphone, [android, custo_beneficio, bateria_longa]).

% Tablets (para quando a Maria atualizar o perfil buscando tablets)
produto('Galaxy Tab S9', tablet, [tablets, android, tela_grande, caneta_spen]).
produto('iPad Air', tablet, [tablets, ios, tela_grande]).
produto('Xiaomi Pad 6', tablet, [tablets, android, custo_beneficio]).

% Automação Residencial (foco nas preferências iniciais do João)
produto('Echo Hub Smart', casa_inteligente, [automacao_residencial, controle_voz, wifi]).
produto('Lampada Inteligente RGB', casa_inteligente, [automacao_residencial, iluminacao, wifi]).
produto('Interruptor Smart Wi-Fi', casa_inteligente, [automacao_residencial, controle_remoto]).

% Segurança Residencial (para quando o João atualizar o perfil buscando segurança)
produto('Camera Wi-Fi 360', seguranca, [seguranca_residencial, automacao_residencial, visao_noturna]).
produto('Fechadura Digital Biometrica', seguranca, [seguranca_residencial, automacao_residencial, biometria]).
produto('Sensor de Movimento Smart', seguranca, [seguranca_residencial, alerta_celular]).


% 3. Perfis Iniciais dos Usuários
% Estrutura: usuario(NomeDoUsuario, ListaDePreferencias).


% Maria: apaixonada por câmeras de alta resolução e sistemas Android
usuario(maria, [camera_alta_resolucao, android]).

% João: busca dispositivos compatíveis com automação residencial
usuario(joao, [automacao_residencial]).