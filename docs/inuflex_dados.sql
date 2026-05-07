use inudesk;

insert into services (label) values
("Local Support"),
("Printing Support"),
("Legacy Applications");

insert into categories (id_service, label) values
(1, "Software"),
(1, "Hardware"),
(1, "Network"),
(2, "Printer"),
(3, "FieldOS"),
(3, "MS Access");

insert into subcategories (id_category, label) values
(1, "Incident"),
(2, "Incident"),
(3, "Incident"),
(4, "Incident"),
(5, "Incident"),
(6, "Incident");

insert into users (display_name, username, passwd) values
("Carlos Bordin", "carlospirulito", "hash1"),
("Amanda Oliveira", "naomi", "hash2"),
("Guilherme Rosa", "darkangel", "hash3"),
("Matheus Pfeffer", "ilovebugs", "hash4");

insert into tickets (id_caller, ticket_type, priority, title, `description`, creation_date, closed_date) values
(1, 'INC', 'High', 'Sistema travando', 'O sistema reinicia sozinho.', '2026-05-01 09:00:00', null),
(2, 'INC', 'Medium', 'Impressora sem papel', 'A impressora do andar 2 está com erro.', '2026-05-01 10:15:00', '2026-05-01 11:30:00'),
(3, 'INC', 'Low', 'Acesso negado', 'Não consigo acessar a pasta de rede.', '2026-05-02 08:30:00', null),
(4, 'INC', 'High', 'Sem internet', 'O cabo de rede não funciona.', '2026-05-02 09:45:00', '2026-05-02 10:20:00'),
(1, 'INC', 'Medium', 'Mouse quebrado', 'O scroll não funciona.', '2026-05-02 11:00:00', '2026-05-02 14:00:00'),
(2, 'INC', 'High', 'Tela azul', 'Computador com tela azul da morte.', '2026-05-03 08:00:00', null),
(3, 'INC', 'Medium', 'FieldOS lento', 'Sistema muito lento hoje.', '2026-05-03 09:30:00', null),
(4, 'INC', 'Low', 'Erro no Access', 'Macro do Access parou de funcionar.', '2026-05-03 10:45:00', '2026-05-04 09:00:00'),
(1, 'INC', 'High', 'Servidor fora', 'Não pinga o servidor principal.', '2026-05-03 13:00:00', '2026-05-03 13:45:00'),
(2, 'INC', 'Medium', 'Toner baixo', 'Aviso de toner na impressora 3.', '2026-05-03 15:20:00', null),
(3, 'INC', 'Low', 'Teclado falhando', 'Tecla espaço prende.', '2026-05-04 08:15:00', '2026-05-04 10:00:00'),
(4, 'INC', 'Medium', 'Erro de login', 'Senha expirada e não renova.', '2026-05-04 09:30:00', '2026-05-04 09:45:00'),
(1, 'INC', 'High', 'Rede instável', 'Quedas constantes na rede wifi.', '2026-05-04 10:40:00', null),
(2, 'INC', 'Medium', 'Impressora atolada', 'Papel preso na bandeja 2.', '2026-05-04 11:10:00', '2026-05-04 11:50:00'),
(3, 'INC', 'Low', 'Monitor piscando', 'Monitor secundário desliga sozinho.', '2026-05-04 14:00:00', null),
(4, 'INC', 'High', 'App fechando', 'FieldOS fecha ao tentar salvar.', '2026-05-04 16:30:00', '2026-05-05 09:30:00'),
(1, 'INC', 'Medium', 'Access corrompido', 'Banco de dados não abre mais.', '2026-05-05 08:00:00', '2026-05-05 11:00:00'),
(2, 'INC', 'Low', 'Cabo solto', 'Cabo de rede sem a trava.', '2026-05-05 08:45:00', null),
(3, 'INC', 'High', 'Virus detectado', 'Alerta de ransomware.', '2026-05-05 09:15:00', '2026-05-05 14:00:00'),
(4, 'INC', 'Medium', 'Sem som', 'Fone de ouvido não é reconhecido.', '2026-05-05 10:20:00', null),
(1, 'INC', 'Low', 'Troca de mouse', 'Mouse antigo com duplo clique.', '2026-05-05 11:30:00', '2026-05-05 13:00:00'),
(2, 'INC', 'High', 'Falha no boot', 'Computador não inicia o Windows.', '2026-05-05 14:15:00', null),
(3, 'INC', 'Medium', 'Lentidão na rede', 'Download muito lento.', '2026-05-05 15:45:00', '2026-05-06 08:30:00'),
(4, 'INC', 'Low', 'Configurar impressora', 'Preciso do driver da HP.', '2026-05-06 08:00:00', '2026-05-06 09:00:00'),
(1, 'INC', 'High', 'FieldOS erro 500', 'Erro no servidor da aplicação.', '2026-05-06 08:30:00', null),
(2, 'INC', 'Medium', 'Permissão Access', 'Preciso de leitura no banco de vendas.', '2026-05-06 09:00:00', '2026-05-06 09:30:00'),
(3, 'INC', 'Low', 'Limpeza impressora', 'Impressão saindo manchada.', '2026-05-06 09:15:00', '2026-05-06 10:00:00'),
(4, 'INC', 'High', 'Queda de energia', 'Nobreak não segurou a carga.', '2026-05-06 09:45:00', null),
(1, 'INC', 'Medium', 'Erro outlook', 'Não envia email com anexo.', '2026-05-06 10:10:00', '2026-05-06 10:50:00'),
(2, 'INC', 'Low', 'Dúvida sistema', 'Onde fica o botão de exportar.', '2026-05-06 11:00:00', '2026-05-06 11:15:00');

insert into incidents (id_ticket, id_affected_user, id_assigned_to, id_service, id_category, id_subcategory, resolution_notes, `status`) values
(1, 1, 2, 1, 1, 1, null, 'New'),
(2, 2, 3, 2, 4, 4, 'Troquei o papel', 'Closed'),
(3, 3, 4, 1, 3, 3, null, 'On Course'),
(4, 4, 1, 1, 3, 3, 'Cabo substituído', 'Solved'),
(5, 1, 2, 1, 2, 2, 'Mouse trocado', 'Closed'),
(6, 2, 3, 1, 2, 2, null, 'New'),
(7, 3, 4, 3, 5, 5, null, 'On Course'),
(8, 4, 1, 3, 6, 6, 'Macro reescrita', 'Closed'),
(9, 1, 2, 1, 3, 3, 'Servidor reiniciado', 'Solved'),
(10, 2, 3, 2, 4, 4, null, 'New'),
(11, 3, 4, 1, 2, 2, 'Teclado limpo e lubrificado', 'Closed'),
(12, 4, 1, 1, 1, 1, 'Senha resetada via AD', 'Solved'),
(13, 1, 2, 1, 3, 3, null, 'On Course'),
(14, 2, 3, 2, 4, 4, 'Papel preso removido com sucesso', 'Closed'),
(15, 3, 4, 1, 2, 2, null, 'New'),
(16, 4, 1, 3, 5, 5, 'Patch de correção instalado', 'Solved'),
(17, 1, 2, 3, 6, 6, 'Backup restaurado com sucesso', 'Closed'),
(18, 2, 3, 1, 3, 3, null, 'On Course'),
(19, 3, 4, 1, 1, 1, 'Varredura completa e remoção', 'Closed'),
(20, 4, 1, 1, 2, 2, null, 'New'),
(21, 1, 2, 1, 2, 2, 'Equipamento novo entregue', 'Solved'),
(22, 2, 3, 1, 2, 2, null, 'On Course'),
(23, 3, 4, 1, 3, 3, 'Rota de firewall ajustada', 'Closed'),
(24, 4, 1, 2, 4, 4, 'Driver correto instalado', 'Solved'),
(25, 1, 2, 3, 5, 5, null, 'New'),
(26, 2, 3, 3, 6, 6, 'Grupo de leitura adicionado', 'Closed'),
(27, 3, 4, 2, 4, 4, 'Limpeza dos cabeçotes feita', 'Solved'),
(28, 4, 1, 1, 2, 2, null, 'On Course'),
(29, 1, 2, 1, 1, 1, 'Perfil do outlook refeito', 'Closed'),
(30, 2, 3, 1, 1, 1, 'Dúvida respondida pelo chat', 'Solved');

