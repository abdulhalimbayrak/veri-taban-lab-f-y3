create database foy3;
use foy3;

create table birimler(
	birim_id int primary key not null,
	birim_ad char(25) not null
);

create table calisanlar(
	calisan_id int primary key not null,
	ad char(25),
	soyad char(25),
	maas int,
	katýlmaTarihi datetime,
	calisan_birim_id int not null,
	foreign key (calisan_birim_id) references birimler(birim_id),
);

create table unvan(
	unvan_calisan_id int not null,
	unvan_calisan char(25),
	unvan_tarih datetime,
	foreign key (unvan_calisan_id) references calisanlar(calisan_id),
);

create table ikramiye(
	ikramiye_calisan_id int not null,
	ikramiye_ucret int,
	ikramiye_tarih datetime,
	foreign key (ikramiye_calisan_id) references calisanlar(calisan_id),
);

insert into birimler values
(1, 'Yazýlým'),
(2, 'Donaným'),
(3, 'Güvenlik');

insert into calisanlar values 
(1, 'Ýsmail'	,'Ýþeri'	, 100000, '2014-02-20 00:00:00.000', 1),
(2, 'Hami'		,'Satýlmýþ'	, 80000	, '2014-06-11 00:00:00.000', 1),
(3, 'Durmuþ'	,'Þahin'	, 300000, '2014-02-20 00:00:00.000', 2),
(4, 'Kaðan'		,'Yazar'	, 500000, '2014-02-20 00:00:00.000', 3),
(5, 'Meryem'	,'Soysaldý'	, 500000, '2014-06-11 00:00:00.000', 3),
(6, 'Duygu'		,'Akþehir'	, 200000, '2014-06-11 00:00:00.000', 2),
(7, 'Kübra'		,'Seyhan'	, 75000	, '2014-01-20 00:00:00.000', 1),
(8, 'Gülcan'	,'Yýldýz'	, 90000	, '2014-04-11 00:00:00.000', 3);

insert into ikramiye values
(1, 5000, '2016-02-20 00:00:00.000'),
(2, 3000, '2016-06-11 00:00:00.000'),
(3, 4000, '2016-02-20 00:00:00.000'),
(4, 4500, '2016-02-20 00:00:00.000'),
(5, 3500, '2016-06-11 00:00:00.000');

insert into unvan values
(1, 'Yönetici'				, '2016-02-20 00:00:00.000'),
(2, 'Personel'				, '2016-02-20 00:00:00.000'),
(8, 'Personel'				, '2016-02-20 00:00:00.000'),
(5, 'Müdür'					, '2016-02-20 00:00:00.000'),
(4, 'Yönetici Yardýmcýsý'	, '2016-02-20 00:00:00.000'),
(7, 'Personel', '2016-02-20 00:00:00.000'),
(6, 'Takým Lideri', '2016-02-20 00:00:00.000'),
(3, 'Takým Lideri', '2016-02-20 00:00:00.000');


select ad, soyad, maas from calisanlar left join birimler on
calisanlar.calisan_birim_id = birimler.birim_id where birim_ad in ('Yazýlým', 'Donaným');


select ad, soyad, maas from calisanlar where maas = (select max(maas) from calisanlar);


select birim_ad, count(calisan_birim_id) from calisanlar left join birimler 
on calisanlar.calisan_birim_id = birimler.birim_id group by birim_ad;


select unvan_calisan, count(unvan_calisan) from unvan 
group by unvan_calisan having count(unvan_calisan) > 1;


select ad, soyad, maas from calisanlar where maas between 50000 and 100000;


select ad, soyad, birim_ad, unvan_calisan, ikramiye_ucret from calisanlar 
left join birimler on calisanlar.calisan_birim_id = birimler.birim_id
left join unvan on unvan.unvan_calisan_id = calisanlar.calisan_id
inner join ikramiye on ikramiye.ikramiye_calisan_id = calisanlar.calisan_id;


select ad, soyad, unvan_calisan from calisanlar
left join unvan on unvan.unvan_calisan_id = calisanlar.calisan_id
where unvan_calisan in ('Müdür', 'Yönetici');


select ad, soyad, maas from calisanlar
left join (select calisan_birim_id, max(maas) as max_maas from calisanlar group by calisan_birim_id) as birim_max_maas
on birim_max_maas.calisan_birim_id = calisanlar.calisan_birim_id 
where maas = max_maas
