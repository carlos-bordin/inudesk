drop database if exists inudesk;
create database inudesk charset utf8mb4 collate utf8mb4_0900_ai_ci;
use inudesk;

create table users (
	id int primary key auto_increment,
    display_name varchar(50) not null,
    username varchar(50) not null unique,
    passwd varchar(255) not null,
    creation_date timestamp default current_timestamp,
    `active` tinyint default 1
);

create table services (
	id int primary key auto_increment,
    label varchar(50) unique not null,
    `active` tinyint default 1
);

create table categories (
	id int primary key auto_increment,
    id_service int not null,
    label varchar(50) not null,
    `active` tinyint default 1,
    
    foreign key (id_service) references services(id),
    unique (id_service, label)
);

create table subcategories (
	id int primary key auto_increment,
    id_category int not null,
    label varchar(50) not null,
    `active` tinyint default 1,
    
	foreign key (id_category) references categories(id),
	constraint uk_category_label unique (id_category, label)
);

create table tickets (
	id int primary key auto_increment,
	id_caller int not null,
    creation_date timestamp default current_timestamp,
    closed_date timestamp null,
    ticket_type enum("INC", "REQ", "RITM", "TASK", "CHG") not null,
    priority enum("Low", "Medium", "High") not null,
	title varchar(255) not null,
	`description` text not null,
    
    # a closed_date DEVE ser depois da creation_date para o check passar
    constraint chk_closed_date check (
		closed_date >= creation_date
    ),
    
    foreign key (id_caller) references users(id)
);

create table ticket_comments (
	id int primary key auto_increment,
    id_ticket int not null,
    date_posted timestamp default current_timestamp,
    `description` text not null,
    
    foreign key (id_ticket) references tickets(id)
);

create table incidents (
	id_ticket int primary key,
	id_affected_user int not null,
	id_assigned_to int not null,
    id_service int not null,
	id_category int not null,
    id_subcategory int not null,
    resolution_notes text,
    `status` enum("New", "On Course", "Solved", "Closed", "Cancelled") not null,
    
    # constraints do tipo CHECK rodam sempre que você chamar o INSERT ou UPDATE. Se a condição falhar, a operação falha.
    # força que seja inserido notas de resolução se um ticket for encerrado
    constraint chk_resolution_notes check (
       `status` in ('New', 'On Course') or resolution_notes is not null
    ),
    
    foreign key (id_ticket) references tickets(id),
	foreign key (id_affected_user) references users(id),
    foreign key (id_assigned_to) references users(id),
	foreign key (id_service) references services(id),
    foreign key (id_category) references categories(id),
	foreign key (id_subcategory) references subcategories(id)
);