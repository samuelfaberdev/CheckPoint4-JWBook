CREATE TABLE user (
  id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
  name VARCHAR(255) NOT NULL,
  email VARCHAR(255) NOT NULL,
  hashedPassword VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=UTF8MB4;

INSERT INTO `user` VALUES (1,'admin', 'admin@admin.fr','$argon2id$v=19$m=65536,t=5,p=1$JvUeRISXzJlRxSj+LTG2qQ$k22+I+Q6kc95sORXJDXCzmf1L4ckAwYiso/hjX4VIyc'),
(2,'user','user@user.fr','$argon2id$v=19$m=65536,t=5,p=1$Vs3jjpmaJkv5vmD5Tt3wvg$W7usz0nor1B1DZK+zXr1NPctYsF8LXJsWSloSCVXtaY');

CREATE TABLE chapter (
  id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
  content TEXT NOT NULL,
  input BOOLEAN,
  choice1content VARCHAR(255) NOT NULL,
  choice1goto INT NOT NULL,
  choice2content VARCHAR(255),
  choice2goto INT,
  choice3content VARCHAR(255),
  choice3goto INT
) ENGINE=InnoDB DEFAULT CHARSET=UTF8MB4;

INSERT INTO `chapter` VALUES 
(1, "Chapitre 1", 0, "Entrer dans le laboratoire", 2, NULL, NULL, NULL, NULL),
(2, "Chapitre 2", 0, "Réagir ! Vite !", 3, NULL, NULL, NULL, NULL),
(3, "Chapitre 3", 0, "Se hisser dans le conduit", 5, "Faire marche arrière et revenir vers la porte", 4, NULL, NULL),
(4, "Chapitre 4", 0, "Ecouter ton ami et décider de continuer sans masque", 7, "Jouer la prudence et perdre quelques précieuses secondes pour en chausser un", 6, NULL, NULL),
(5, "Chapitre 5", 0, "La droite ?", 9, "La gauche ?", 8, NULL, NULL),
(6, "Chapitre 6", 0, "FIN !<br />Ton aventure, hélas, s'arrête tristement ici. Libre à toi, cependant, de ne pas rester sur cet échec et de retourner en arrière pour recommencer ton enquête et prendre, cette fois, de meilleures décisions !", 3, NULL, NULL, NULL, NULL),
(7, "Chapitre 7", 0, "FIN !<br />Ton aventure, hélas, s'arrête tristement ici. Libre à toi, cependant, de ne pas rester sur cet échec et de retourner en arrière pour recommencer ton enquête et prendre, cette fois, de meilleures décisions !", 3, NULL, NULL, NULL, NULL),
(8, "Chapitre 8", 0, "Aller à la suite", 10, NULL, NULL, NULL, NULL),
(9, "Chapitre 9", 0, "Continuer", 10, NULL, NULL, NULL, NULL),
(10, "Chapitre 10", 1, "Tu n'as pas d'autre choix que de réussir cette énigme, car la porte ne s'ouvrira pas d'une autre façon et les flammes seront bientôt là... Dépêche-toi !", 11, NULL, NULL, NULL, NULL),
(11, "Chapitre 11", 0, "BRAVO ! L'histoire s'arrête pour le moment ici... To be continued...", 11, NULL, NULL, NULL, NULL);