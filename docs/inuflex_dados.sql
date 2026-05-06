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

select * from tickets;
