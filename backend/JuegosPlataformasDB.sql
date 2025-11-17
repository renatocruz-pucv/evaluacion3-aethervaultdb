CREATE DATABASE JuegosPlataformasDB;
USE JuegosPlataformasDB;

CREATE TABLE Juegos (
    juego_id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(255) NOT NULL UNIQUE,
    genero VARCHAR(100),
    desarrollador VARCHAR(150),
    fecha_lanzamiento DATE,
    precio DECIMAL(10, 2),
    url_imagen VARCHAR(512)
);

CREATE TABLE Plataformas (
    plataforma_id INT PRIMARY KEY AUTO_INCREMENT,
    nombre_plataforma VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Juegos_por_Plataforma (
    juego_id INT,
    plataforma_id INT,
    es_exclusivo BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (juego_id, plataforma_id),
    FOREIGN KEY (juego_id) REFERENCES Juegos(juego_id) ON DELETE CASCADE,
    FOREIGN KEY (plataforma_id) REFERENCES Plataformas(plataforma_id) ON DELETE CASCADE
);
-- 2.1 Datos en la Tabla Plataformas (IDs Fijos: 1=PC, 2=PS5, 3=Xbox, 4=Switch, 5=Móvil)
INSERT INTO Plataformas (nombre_plataforma) VALUES
('PC'),
('PlayStation 5'),
('Xbox Series X/S'),
('Nintendo Switch'),
('Móvil (iOS/Android)');

INSERT INTO Juegos (nombre, genero, desarrollador, fecha_lanzamiento, precio, url_imagen) VALUES
('Elden Ring', 'RPG de Acción', 'FromSoftware', '2022-02-25', 59.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/elden_ring_rh1lb9.png'),
('Hogwarts Legacy', 'RPG de Aventura', 'Avalanche Software', '2023-02-10', 69.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/hogwarts_legacy_fwynrm.jpg'),
('Cyberpunk 2077: Phantom Liberty', 'RPG de Acción', 'CD Projekt Red', '2023-09-26', 29.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/cyberpunk_2077_pkxq45.jpg'),
('Baldur''s Gate 3', 'RPG Táctico', 'Larian Studios', '2023-08-03', 59.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Baldurs-Gate-3_qg236o.jpg'),
('Diablo IV', 'RPG de Acción', 'Blizzard', '2023-06-06', 69.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/diablo_4_dpwlpy.png'),
('Call of Duty: Modern Warfare III (2023)', 'Shooter', 'Activision', '2023-11-10', 69.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/cod_mw3_ifcaks.jpg'),
('Resident Evil 4 Remake', 'Survival Horror', 'Capcom', '2023-03-24', 59.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/resident_evil_4_hb5j7o.jpg'),
('Starfield', 'RPG de Ciencia Ficción', 'Bethesda Game Studios', '2023-09-06', 69.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Starfield_jms1eq.jpg'),
('Horizon Forbidden West', 'RPG de Acción', 'Guerrilla Games', '2022-02-18', 49.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/horizon-forbidden-west_cyaihp.jpg'),
('God of War Ragnarök', 'Aventura de Acción', 'Santa Monica Studio', '2022-11-09', 59.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/gow_ragnarok_fugvke.jpg'),
('The Legend of Zelda: Tears of the Kingdom', 'Aventura', 'Nintendo', '2023-05-12', 69.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/The_Legend_of_Zelda_-_Tears_of_the_Kingdom_bhgxc7.jpg'),
('Final Fantasy XVI', 'RPG de Acción', 'Square Enix', '2023-06-22', 69.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Final_Fantasy_XVI_v95yqi.jpg'),
('Dead Space Remake', 'Survival Horror', 'Motive Studio', '2023-01-27', 59.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Dead_Space_Remake_tx4rnr.jpg'),
('Gran Turismo 7', 'Simulación de Carreras', 'Polyphony Digital', '2022-03-04', 59.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Gran_Turismo_7_px1hvv.jpg'),
('Pokémon Scarlet and Violet', 'RPG', 'Game Freak', '2022-11-18', 59.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Pok%C3%A9mon_Scarlet_and_Violet_jfsddy.jpg'),
('Marvel''s Spider-Man 2', 'Aventura de Acción', 'Insomniac Games', '2023-10-20', 69.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Marvel_s_Spider-Man_2_mkl6um.jpg'),
('Call of Duty: Warzone Mobile', 'Shooter', 'Activision', '2024-03-21', 0.00, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Call_of_Duty_Warzone_Mobile_rn4vpy.jpg'),
('Stray', 'Aventura', 'BlueTwelve Studio', '2022-07-19', 29.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Stray_p5drxw.jpg'),
('Sifu', 'Lucha', 'Sloclap', '2022-02-08', 39.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Sifu_th2gyn.jpg'),
('A Plague Tale: Requiem', 'Aventura Sigilosa', 'Asobo Studio', '2022-10-18', 59.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/A_Plague_Tale_Requiem_nmdrrn.jpg'),
('Bayonetta 3', 'Hack and Slash', 'PlatinumGames', '2022-10-28', 59.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Bayonetta_3_kww3or.jpg'),
('Splatoon 3', 'Shooter', 'Nintendo', '2022-09-09', 59.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Splatoon_3_wks27z.jpg'),
('Gotham Knights', 'RPG de Acción', 'WB Games Montréal', '2022-10-21', 49.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Gotham_Knights_vxq7lf.jpg'),
('Need for Speed Unbound', 'Carreras', 'Criterion Games', '2022-12-02', 49.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Need_for_Speed_Unbound_r89vi8.jpg'),
('Crisis Core: Final Fantasy VII Reunion', 'RPG', 'Square Enix', '2022-12-13', 49.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Crisis_Core_Final_Fantasy_VII_tj6hdb.jpg'),
('Fire Emblem Engage', 'RPG Táctico', 'Intelligent Systems', '2023-01-20', 59.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Fire_Emblem_Engage_nodllq.jpg'),
('Dead Island 2', 'RPG de Acción', 'Dambuster Studios', '2023-04-21', 69.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Dead_Island_2_rjb3hq.jpg'),
('Octopath Traveler II', 'RPG', 'Square Enix', '2023-02-24', 59.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Octopath_Traveler_II_khfzh8.jpg'),
('Street Fighter 6', 'Lucha', 'Capcom', '2023-06-02', 59.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Street_Fighter_6_fqyatu.jpg'),
('Pikmin 4', 'Estrategia', 'Nintendo', '2023-07-21', 59.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Pikmin_4_lvwocm.jpg'),
('Lies of P', 'RPG de Acción', 'Round8 Studio', '2023-09-19', 59.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Lies_of_P_p7bxnt.jpg'),
('Forza Motorsport', 'Simulación de Carreras', 'Turn 10 Studios', '2023-10-10', 69.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Forza_Motorsport_ubbayq.jpg'),
('Super Mario Bros. Wonder', 'Plataformas', 'Nintendo', '2023-10-20', 59.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Super_Mario_Bros._Wonder_t4ce4y.jpg'),
('Alan Wake 2', 'Survival Horror', 'Remedy Entertainment', '2023-10-27', 59.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Alan_Wake_2_hxvgr8.jpg'),
('EA Sports FC 24', 'Deportes', 'EA Vancouver', '2023-09-29', 69.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/EA_Sports_FC_24_llzplt.jpg'),
('Armored Core VI', 'Acción Mecanizada', 'FromSoftware', '2023-08-25', 59.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Armored_Core_VI_kx3n7g.jpg'),
('Sea of Stars', 'RPG', 'Sabotage Studio', '2023-08-29', 34.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Sea_of_Stars_zrjkle.png'),
('Assassin''s Creed Mirage', 'Aventura de Acción', 'Ubisoft Bordeaux', '2023-10-05', 49.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Assassin_s_Creed_Mirage_le1g3n.jpg'),
('Mortal Kombat 1', 'Lucha', 'NetherRealm Studios', '2023-09-14', 69.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Mortal_Kombat_1_g2kbp2.jpg'),
('Star Wars Jedi: Survivor', 'Aventura de Acción', 'Respawn Entertainment', '2023-04-28', 69.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Star_Wars_Jedi_Survivor_rci75h.jpg'),
('Hi-Fi RUSH', 'Acción Rítmica', 'Tango Gameworks', '2023-01-25', 29.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Hi-Fi_RUSH_n6hpc9.jpg'),
('Call of Duty: Modern Warfare II (2022)', 'Shooter', 'Infinity Ward', '2022-10-28', 69.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Call_of_Duty_Modern_Warfare_II_2022_rqvrfy.jpg'),
('Minecraft', 'Sandbox', 'Mojang', '2011-11-18', 29.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Minecraft_p39bwk.jpg'),
('Grand Theft Auto V', 'Aventura de Acción', 'Rockstar Games', '2013-09-17', 19.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Grand_Theft_Auto_V_tgxd5r.jpg'),
('Red Dead Redemption 2', 'Aventura de Acción', 'Rockstar Games', '2018-10-26', 49.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Red_Dead_Redemption_2_tsicyo.jpg'),
('Among Us', 'Social Deduction', 'Innersloth', '2018-11-16', 4.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Among_Us_gdlan3.jpg'),
('Genshin Impact', 'RPG de Acción', 'miHoYo', '2020-09-28', 0.00, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Genshin_Impactv_mpw9xq.jpg'),
('Marvel''s Midnight Suns', 'RPG Táctico', 'Firaxis Games', '2022-12-02', 59.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Marvel_s_Midnight_Suns_xihx88.jpg'),
('Dead by Daylight Mobile', 'Survival Horror', 'Behaviour Interactive', '2020-04-16', 0.00, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Dead_by_Daylight_Mobile_mauz99.jpg'),
('Halo Infinite', 'Shooter', '343 Industries', '2021-12-08', 59.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Halo_Infinite_wo0hyv.jpg'),
('Hades', 'Roguelike de Acción', 'Supergiant Games', '2020-09-17', 24.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Hades_tcmtvh.png'),
('Animal Crossing: New Horizons', 'Simulación Social', 'Nintendo', '2020-03-20', 59.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Animal_Crossing_New_Horizons_bp21cc.jpg'),
('Microsoft Flight Simulator', 'Simulación', 'Asobo Studio', '2020-08-18', 59.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Microsoft_Flight_Simulator_tuwf6m.jpg'),
('Returnal', 'Roguelike de Disparos', 'Housemarque', '2021-04-30', 49.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Returnal_wbxtbk.jpg'),
('Ghost of Tsushima', 'Aventura de Acción', 'Sucker Punch', '2020-07-17', 49.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Ghost_of_Tsushima_mazsia.jpg'),
('Monster Hunter Rise', 'RPG de Acción', 'Capcom', '2021-03-26', 39.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Monster_Hunter_Rise_a7ebcn.png'),
('It Takes Two', 'Aventura Cooperativa', 'Hazelight Studios', '2021-03-26', 39.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/It_Takes_Two_e886f5.jpg'),
('Doom Eternal', 'Shooter', 'id Software', '2020-03-20', 39.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Doom_Eternal_ibadwe.jpg'),
('Demon''s Souls Remake', 'RPG de Acción', 'Bluepoint Games', '2020-11-12', 69.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Demon_s_Souls_Remake_ly5o2w.jpg'),
('Disco Elysium', 'RPG', 'ZA/UM', '2019-10-15', 39.99, 'https://res.cloudinary.com/dk1i1l0cc/image/upload/w_300,q_80,f_auto/Disco_Elysium_zkjkgv.jpg');

-- Las IDs de Plataforma son: 1=PC, 2=PS5, 3=Xbox, 4=Switch, 5=Móvil
INSERT INTO Juegos_por_Plataforma (juego_id, plataforma_id, es_exclusivo) VALUES
(1, 1, FALSE), (1, 2, FALSE), (1, 3, FALSE), -- Elden Ring
(2, 1, FALSE), (2, 2, FALSE), (2, 3, FALSE), (2, 4, FALSE), -- Hogwarts Legacy
(3, 1, FALSE), (3, 2, FALSE), (3, 3, FALSE), -- Cyberpunk DLC
(4, 1, FALSE), (4, 2, FALSE), (4, 3, FALSE), -- Baldur's Gate 3
(5, 1, FALSE), (5, 2, FALSE), (5, 3, FALSE), -- Diablo IV
(6, 1, FALSE), (6, 2, FALSE), (6, 3, FALSE), -- CoD MW3
(7, 1, FALSE), (7, 2, FALSE), (7, 3, FALSE), (7, 4, FALSE), -- Resident Evil 4 Remake
(8, 1, FALSE), (8, 3, TRUE), -- Starfield (Excl. PS5)
(9, 2, TRUE), -- Horizon Forbidden West (Excl. Xbox/PC)
(10, 2, TRUE), -- God of War Ragnarök (Excl. Xbox/PC)
(11, 4, TRUE), -- Zelda: Tears of the Kingdom (Excl. Nintendo)
(12, 2, TRUE), -- Final Fantasy XVI (Excl. Xbox/Switch)
(13, 1, FALSE), (13, 2, FALSE), (13, 3, FALSE), -- Dead Space Remake
(14, 2, TRUE), -- Gran Turismo 7 (Excl. Xbox/PC/Switch)
(15, 4, TRUE), -- Pokémon S/V (Excl. Nintendo)
(16, 2, TRUE), -- Spider-Man 2 (Excl. Xbox/PC/Switch)
(17, 5, TRUE), -- Warzone Mobile (Excl. Consolas/PC)
(18, 1, FALSE), (18, 2, FALSE), (18, 3, FALSE), -- Stray
(19, 1, FALSE), (19, 2, FALSE), (19, 3, FALSE), -- Sifu
(20, 1, FALSE), (20, 2, FALSE), (20, 3, FALSE), -- A Plague Tale: Requiem
(21, 4, TRUE), -- Bayonetta 3 (Excl. Nintendo)
(22, 4, TRUE), -- Splatoon 3 (Excl. Nintendo)
(23, 1, FALSE), (23, 2, FALSE), (23, 3, FALSE), -- Gotham Knights
(24, 1, FALSE), (24, 2, FALSE), (24, 3, FALSE), -- Need for Speed Unbound
(25, 1, FALSE), (25, 2, FALSE), (25, 3, FALSE), (25, 4, FALSE), -- Crisis Core
(26, 4, TRUE), -- Fire Emblem Engage (Excl. Nintendo)
(27, 1, FALSE), (27, 2, FALSE), (27, 3, FALSE), -- Dead Island 2
(28, 1, FALSE), (28, 2, FALSE), (28, 3, FALSE), (28, 4, FALSE), -- Octopath Traveler II
(29, 1, FALSE), (29, 2, FALSE), (29, 3, FALSE), -- Street Fighter 6
(30, 4, TRUE), -- Pikmin 4 (Excl. Nintendo)
(31, 1, FALSE), (31, 2, FALSE), (31, 3, FALSE), -- Lies of P
(32, 1, FALSE), (32, 3, TRUE), -- Forza Motorsport (Excl. PS5/Switch)
(33, 4, TRUE), -- Mario Wonder (Excl. Nintendo)
(34, 1, FALSE), (34, 2, FALSE), (34, 3, FALSE), -- Alan Wake 2
(35, 1, FALSE), (35, 2, FALSE), (35, 3, FALSE), (35, 4, FALSE), -- EA Sports FC 24 (Todos)
(36, 1, FALSE), (36, 2, FALSE), (36, 3, FALSE), -- Armored Core VI
(37, 1, FALSE), (37, 2, FALSE), (37, 3, FALSE), (37, 4, FALSE), -- Sea of Stars
(38, 1, FALSE), (38, 2, FALSE), (38, 3, FALSE), -- AC Mirage
(39, 1, FALSE), (39, 2, FALSE), (39, 3, FALSE), -- Mortal Kombat 1
(40, 1, FALSE), (40, 2, FALSE), (40, 3, FALSE), -- Star Wars Jedi: Survivor
(41, 1, FALSE), (41, 3, TRUE), -- Hi-Fi RUSH (Excl. PS5/Switch)
(42, 1, FALSE), (42, 2, FALSE), (42, 3, FALSE), -- CoD MW2 (2022)
(43, 1, FALSE), (43, 2, FALSE), (43, 3, FALSE), (43, 4, FALSE), (43, 5, FALSE), -- Minecraft (Todos)
(44, 1, FALSE), (44, 2, FALSE), (44, 3, FALSE), -- GTA V (PC, PS5, Xbox)
(45, 1, FALSE), (45, 2, FALSE), (45, 3, FALSE), -- RDR2 (PC, PS5, Xbox)
(46, 1, FALSE), (46, 4, FALSE), (46, 5, FALSE), -- Among Us (PC, Switch, Móvil)
(47, 1, FALSE), (47, 5, TRUE), -- Genshin Impact (PC, Móvil)
(48, 1, FALSE), (48, 2, FALSE), (48, 3, FALSE), (48, 4, FALSE), -- Marvel's Midnight Suns
(49, 5, TRUE), -- Dead by Daylight Mobile (Solo Móvil)
(50, 1, FALSE), (50, 3, TRUE), -- Halo Infinite (PC, Xbox)
(51, 1, FALSE), (51, 4, FALSE), -- Hades (PC, Switch, PS5, Xbox)
(51, 2, FALSE), (51, 3, FALSE),
(52, 4, TRUE), -- Animal Crossing: New Horizons (Switch Exclusivo)
(53, 1, FALSE), (53, 3, TRUE), -- Microsoft Flight Simulator (PC, Xbox Exclusivo)
(54, 1, FALSE), (54, 2, TRUE), -- Returnal (PC, PS5 Exclusivo)
(55, 2, TRUE), -- Ghost of Tsushima (PS5 Exclusivo)
(56, 1, FALSE), (56, 4, FALSE), -- Monster Hunter Rise (PC, Switch)
(57, 1, FALSE), (57, 2, FALSE), (57, 3, FALSE), -- It Takes Two (PC, PS5, Xbox)
(58, 1, FALSE), (58, 2, FALSE), (58, 3, FALSE), (58, 4, FALSE), -- Doom Eternal (PC, PS5, Xbox, Switch)
(59, 2, TRUE), -- Demon's Souls Remake (PS5 Exclusivo)
(60, 1, FALSE), (60, 2, FALSE), (60, 4, FALSE); -- Disco Elysium (PC, PS5, Switch)

DROP DATABASE juegosplataformasdb