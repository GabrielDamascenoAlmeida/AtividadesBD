create database db_pokemon;
use db_pokemon;

create table tb_treinador (
	id_treinador int auto_increment not null,
    nome_treinador varchar(100) not null,
    idade_treinador date not null,
    qtde_pokemons int not null,
    constraint pk_id_treinador primary key (id_treinador)
);

alter table tb_treinador
add column id_equipe int,
add constraint fk_id_equipe foreign key (id_equipe) references tb_equipe (id_equipe); 

drop table tb_treinador;
select * from tb_treinador;

update tb_treinador set id_equipe = 11 where id_treinador = 3;
update tb_treinador set id_equipe = 12 where id_treinador = 4;

alter table tb_treinador 
drop column id_equipe,
drop constraint fk_id_equipe;

insert into tb_treinador
(nome_treinador,idade_treinador,qtde_pokemons)values
("Ash","1999-09-01",6),
("Misty","1999-09-01",6);

create table tb_equipe (
	id_equipe int auto_increment,
    nome_equipe varchar(100),
    id_treinador int,
    id_pokemon1 int,
    id_pokemon2 int,
    id_pokemon3 int,
    id_pokemon4 int,
    id_pokemon5 int,
    id_pokemon6 int,
    constraint pk_id_equipe primary key (id_equipe),
    constraint fk_id_treinador foreign key (id_treinador) references tb_treinador (id_treinador),
    constraint fk_id_pokemon1 foreign key (id_pokemon1) references tb_pokemon (id_pokemon),
    constraint fk_id_pokemon2 foreign key (id_pokemon2) references tb_pokemon (id_pokemon),
    constraint fk_id_pokemon3 foreign key (id_pokemon3) references tb_pokemon (id_pokemon),
    constraint fk_id_pokemon4 foreign key (id_pokemon4) references tb_pokemon (id_pokemon),
    constraint fk_id_pokemon5 foreign key (id_pokemon5) references tb_pokemon (id_pokemon),
    constraint fk_id_pokemon6 foreign key (id_pokemon6) references tb_pokemon (id_pokemon)
);

drop table tb_equipe;
select * from tb_equipe;

insert into tb_equipe
(nome_equipe,id_treinador,id_pokemon1,id_pokemon2,id_pokemon3,id_pokemon4,id_pokemon5,id_pokemon6)values
("Equipe Ash",3,5,6,9,3,4,8),
("Equipe Misty",4,1,2,7,10,11,3)
;

create table tb_pokemon (
	id_pokemon int auto_increment not null,
    nome_pokemon varchar(50) not null,
    forma_pokemon varchar(100),
    tipo_1 enum("bug","normal","poison","flying","eletric","grass","fire","water","ground","fighting","psychic","rock","ghost","dragon","fairy","dark","ice","steel") not null,
    tipo_2 enum("N","bug","normal","poison","flying","eletric","grass","fire","water","ground","fighting","psychic","rock","ghost","dragon","fairy","dark","ice","steel"),
    hp int not null,
    ataque int not null,
    defesa int not null,
    ataque_especial int not null,
    defesa_especial int not null,
    agilidade int not null,
    geracao enum("1","2","3","4","5","6","7","8") not null,
    constraint pk_id_pokemon primary key (id_pokemon)
);

insert into tb_pokemon
(nome_pokemon,forma_pokemon,tipo_1,tipo_2,hp,ataque,defesa,ataque_especial,defesa_especial,agilidade,geracao)values
("Squirtle","","water","N",44,48,65,50,64,43,1),
("Psyduck","","water","N",50,52,48,65,50,55,1),
("Totodile","","water","N",50,65,64,44,48,43,2),
("Heracross","","bug","fighting",80,125,75,40,95,85,2),
("Steelix","","steel","ground",75,85,200,55,65,30,2),
("Magmar","","fire","N",65,95,57,100,85,93,1),
("Gyarados","","water","flying",95,125,79,60,100,81,1),
("Electabuzz","","eletric","N",65,83,57,95,85,100,1),
("Charizard","","fire","flying",78,84,78,109,85,100,1),
("Togepi","","fairy","N",35,20,65,40,65,20,2),
("Cubchoo","","Ice","N",55,70,40,60,40,40,5);

drop table tb_pokemon;
select * from tb_pokemon;