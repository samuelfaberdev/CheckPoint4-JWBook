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
(1, "<p>
  Une feuille de palmier te gifle le visage et laisse sur ta peau quelques
  gouttes d'eau fraîche. La jungle te fait face mais tu n'éprouves pas le
  moindre sentiment de peur ni d'angoisse. En tout cas, pas encore.
</p>
<p>
  Est-ce bien toi qui te trouves ici, à cet endroit, en cet instant ? Tu hésites
  à te pincer pour vérifier si tu n'es pas plutôt en train de rêver, mais non...
  Il te suffit de lire le nom qui est inscrit sur le badge que tu arbores
  fièrement sur ton coeur. Ce badge porte le logo de Jurassic World - la
  silhouette noire d'un tyrannosaure sur fond rouge -, ainsi que ton nom :
</p>
<br />
<p>
  DARIUS<br />
  Colo du crétacé
</p>
<br />
<p>
  Oui, tu es bien Darius. Et donc, tu te trouves bien sur l'île de Jurassic
  World, intégrén comme d'autres adolescents, à la fameuse colo du crétacé.
  C'était un rêve pour toi, et aujourd'hui il est devenu réalité...
</p>
<p>
  — Tout va bien, Darius ? te demande Kenji, qui chemine à côté de toi en
  direction du laboratoire.
</p>
<p>
  Tu le rassures. Oui, tout va bien, même si vous n'avez pas emprunté le sentier
  ''officiel'', à découvert, qui mène au laboratoire de l'île. Vous êtes en
  mission secrète, <em>votre</em> mission secrète : visiter le laboratoire du
  célèbre et très talentueux docteur Wu, le créateur de tous ces fabuleux
  dinosaures présents sur l'île... Puisqu'il vous a été impossible de convaincre
  Dave et Roxie (les deux adultes paléontoloques qui dirigent la colo et
  veillent sur vous) de vous faire visiter les lieux, vous avez décidé de vous
  autoriser une visite nocturne. Il faudra vous montrer discrets car si l'un des
  adultes de l'île vous surprend cette nuit, vous pourriez bien être contraint
  de quitter la colo... C'est une idée de Kenji, mais tu y as tout de suite
  adhéré.
</p>
<p>
  Ton compagnon d'expéditation a un côté tête brûlée et un peu vantard que tu
  n'as pas. Toi, tu es plus prudent, plus réfléchi, mais tu n'en aimes pas moins
  l'aventure et les défis.
</p>
<p>
— On est presque arrivés, chuchote ton ami.</p>
<p>Il se met à pouffer et ajoute :</p>
<p>Quand même... Tu aurais pu mettre autre chose que ce blouson jaune vif !</p>
<p>
  Tu te mords les lèvres. C'est vrai que Kenji, lui, porte un sweat-shirt bleu
  foncé et un pantalon beige qui ressemblent davantage à une tenue de
  camouflage.
</p>
<p>
  Vous passez une dernière clairière et, au creux des palmiers touffus, vous
  apercevez les contours du bâtiment contenant le laboratoire. C'est une sorte
  de parallélépipède rectangle, gris et noir, plongé dans la pénombre de la
  nuit. Une petite diode rouge clignote tout en bas. L'endroit où se situe
  l'entrée du laboratoire, très probablement...
</p>
<p>
  À cet instant, tu sens ton coeur se serrer dans ta poitrine. Tu demandes à
  Kenji s'il est sûr et certain que le laboratoire est désert à cette heure-ci.
  Pour toute réponse, ton ami sort une carte magnétique de sa poche.
</p>
<p>
  — Ne t'inquiète pas, dit-il. Et avec cette carte que j'ai piquée à Dave, on ne
  va même pas faire sonner la moindre alarme !
</p>
<p>
  Tant mieux. Car à cet instant, tu ne peux pas t'empêcher de penser à ton père.
  Vous étiez tous les deux passionnés par les dinosaures et la paléontologie, et
  tu lui avais promis, avant sa mort, de parvenir à intégrer la colo du crétacé.
  Quelle fierté aurait-il éprouvé à te savoir ici, sur Isla Nublar, après avoir
  triomphé à ton jeu vidéo favori qui t'a permis d'obtenir le sésame pour la
  colo ! Alors il s'agit de ne pas le décevoir, évidemment. Pour te donner du
  courage, tu serres fort dans ta paume droite la dent de dinosaure qu'il t'a
  offerte et que tu portes autour du cou, en pendentif.
</p>
<p>— Prêt, Darius ? demande Kenji.</p>
<p>
  Pour toute réponse, c'est toi qui fais le premier pas vers la porte d'entrée.
  Vous sortez de la clairière. Il fait sombre. La diode clignote toujours. Tu ne
  perçois aucun autre bruit que le vent qui agite doucement les feuillages aux
  alentours.
</p>
<p>
  Kenji passe la carte magnétique devant le boîtier contenant la diode. Bip.
  Elle passe du rouge au vert.
</p>
<p>La porte coulisse dans un chuintement. Tu retiens ta respiration.</p>
", 0, "Entrer dans le laboratoire", 2, NULL, NULL, NULL, NULL),
(2, "<p>
  Tu retenais ta respiration parce que tu sentais une petite appréhension naître
  au fond de toi, mais là, c'est autre chose ! Tu as le souffle coupé par ce que
  tu es en train de découvrir. Kenji est tout aussi étonné que toi... Et
  pourtant, il lui en faut, à ton copain, lui dont le père est un très riche
  homme d'affaires ! Une fois le premier couloir traversé, vous êtes entrés dans
  une pièce bardée d'ordinateurs, d'écrans plats et de dispositifs scientifiques
  et médicaux que vous découvrez pour la première fois. C'est un déluge de
  technologies que vous avez devant vos yeux. La salle, haute de plafond,
  contient plusieurs cellules ovales aux vitres épaisses et contenant, elles
  aussi, des machines.
</p>
<p>
  Sur le plus grand des écrans plasmas, situés en hauteur, des formules
  mathématiques contenant des symboles que tu ne connais même pas défilent à
  toute vitesse. Ton regard ne peut s'en défaire, et Kenji est obligé de te
  tirer par la manche pour te faire part de sa découverte.
</p>
<p>
  — Regarde ! souffle-t-il en désignant une sorte de réfrigérateur géant aux
  parois de verre. Un incubateur d'œufs de dinosaures... Sûrement pour les faire
  éclore plus vite !
</p>
<p>
  En effet, tu distingues onze oeufs de tailles et de couleurs variées, à
  l'intérieur.
</p>
<p>
  — Si Brooklynn était là, ajoute Kenji, elle prendrait des dizaines de photos
  pour les publier sur ses réseaux sociaux... Tu ne crois pas ?
</p>

<p>
  Kenji est déjà ailleurs. Toi, tu t'approches d'une cellule protégée par des
  vitres derrière lesquelles se trouvent plusieurs tubes contenant des liquides
  fluorescents. Dans le tube jaune, tu crois voir nager une curieuse créature au
  corps longiligne et à la mâchoire puissante, hérissée de centaines de petites
  dents pointues... Tu notes que, dans cette partie du laboratoire, ça sent fort
  l'éther.
</p>
<p>
  Tu te retournes. C'est curieux... Kenji n'est plus dans la pièce principale !
</p>
<p>— Ici ! lance-t-il en essayant de ne pas parler trop fort.</p>
<p>
  Ton ami a décidément beaucoup de culot ! Il est entré dans le bureau personnel
  du docteur Wu et s'est même assis dans son gros fauteuil de cuir. Tu lui
  conseilles de ne pas toucher à l'ordinateur, qui est sûrement protégé. Mais
  Kenji hausse les épaules.
</p>
<p>— À cinq ans, se vante-t-il, je hackais déjà le portable de mon père...</p>
<p>
  Et il se met à pianoter sur le clavier, les yeux rivés sur l'écran. Des
  chiffres verts et bleus se mettent à défiler devant vos yeux et se reflètent
  intensément dans ceux de ton camarade.
</p>
<p>— Du gâteau ! lance-t-il en riant.</p>
<p>
  Mais l'écran d'ordinateur s'éteint une fraction de seconde après cette
  remarque. Et d'ailleurs, tout s'éteint ! Le laboratoire tout entier est plongé
  dans l'obscurité, et une sirène stridente se met à retentir et vous vrille
  instantanément les tympans.
</p>
<p>Kenji a bondi.</p>", 0, "Réagir ! Vite !", 3, NULL, NULL, NULL, NULL),
(3, "<p>Kenji sort du bureau du docteur Wu à toute allure, et tu le suis.</p>
<p>
  — Un virus est entré dans le système du laboratoire, et dans le système du
  parc tout entier, s'écrie ton ami.
</p>
<p>Il doit hurler pour couvrir le bruit atroce de l'alarme.</p>
<p>
  — J'ai été obligé de débrancher le pare-feu pour hacker l'ordinateur de Wu, et
  je pense que quelqu'un en a profité pour pénétrer le système et le dérégler !
</p>
<p>
  À la lueur d'un panneau lumineux « Issue de secours », tu observes le visage
  de Kenji. Il grimace. Peu importe qui a déréglé le système, ce n'est vraiment
  pas le moment de chercher à le savoir. Si c'est bien le logiciel qui gère
  toutes les installations de l'île qui est devenu fou — le logiciel qui gère
  aussi les ouvertures et les fermetures des enclos des dinosaures les plus
  dangereux d'Isla Nublar —, alors cela signifie que votre rêve d'une nuit de
  découverte peut vite se transformer en cauchemar...
</p>
<p>
  Et vous ne tardez pas à en avoir l'illustration lorsque vous voyez toutes les
  portes du laboratoire se fermer et se calfeutrer. Des coussins noirs se
  gonflent sur les chambranles afin de ne plus laisser passer l'air. Vous voilà
  prisonniers !
</p>
<p>
  Un gaz qui ressemble à une épaisse fumée blanche t'irrite aussitôt le nez se
  met à se répandre dans la salle principale du laboratoire. Si vous ne trouvez
  pas un moyen de sortir de là au plus vite, vous risquez de manquer d'air et
  d'être vite asphyxiés !
</p>
<p>
  — Alerte maximale ! Processus de désinfection enclenché ! crache une voix
  mécanique, par un haut-parleur. Alerte maximale !
</p>
<p>— Ce truc est devenu dingue, peste Kenji.</p>
<p>Il te prend le bras.</p>
<p>
  — Va vers la gauche, je vais vers la droite. Celui qui trouve un moyen de
  sortir de cet enfer hurle pour appeler l'autre... OK, mon ami ?
</p>
<p>
  Tu hoches la tête. La fumée progresse vite dans cet espace clos, mais tu
  parviens à garder une longueur d'avance. Est-ce vraiment une bonne idée de
  vous séparer avec Kenji ? De toute façon, il est trop tard pour te poser la
  question.
</p>
<p>
  Au-dessus de toi, percé dans le plafond, tu observes un conduit de ventilation
  assez large pour te permettre de t'échapper de cette pièce maudite. Mais où
  va-t-il te mener ? Et si c'était une voie sans issue ? Ne vaudrait-il mieux
  pas rebrousser chemin vers la porte principale, celle par laquelle vous êtes
  entrés, pour tenter de forcer le passage et de sortir de cet enfer ?
</p>
<p>C'est ton premier choix et il pourrait — déjà — s'avérer crucial.</p>
<p>Que décides-tu ?</p>", 0, "Se hisser dans le conduit", 5, "Faire marche arrière et revenir vers la porte", 4, NULL, NULL),
(4, "<p>
  Tu avances dans la fumée en retenant ta respiration. Mais tu ne tiens pas
  longtemps et, dès que tu respires à nouveau, le gaz s'infiltre par ton nez et
  par ta bouche, et c'est comme si tu recevais des centaines de petites piqûres
  dans tes narines et au fond de ta gorge. C'est très douloureux, c'est même
  horrible !
</p>
<p>
  Tu bloques de nouveau ta respiration le temps de franchir les quelques mètres
  qui te séparent de la porte principale. Kenji a eu la même idée que toi, et ça
  ne t'étonne pas ! Tu distingues parfaitement son blouson bleu au creux de
  cette purée de pois. Il s'acharne sur le boîtier électronique qui commande
  l'ouverture, passant et repassant la carte magnétique de Dave dessus. sans
  succès. Il donne alors un coup de poing sur le boîtier. Les diodes se mettent
  à clignoter en violet. Tu le tires par la manche tandis que le gaz commence
  aussi à te faire pleurer. La violence ne résoudra rien, tu en es persuadé. Il
  faut trouver un autre moyen d'ouvrir la porte puisque le boîtier est,
  semble-t-il, inopérant.
</p>
<p>
  Sur ta droite, dans une petite vitrine, tu repères deux masques protecteurs
  qui pourraient te permettre d'avancer sans t'asphyxier dans le laboratoire —
  ou, en tout cas, de gagner du temps.
</p>
<p>— Laisse ! crie Kenji. On n'a pas le temps !</p>
<p>Est-ce aussi ton avis ?</p>", 0, "Ecouter ton ami et décider de continuer sans masque", 7, "Jouer la prudence et perdre quelques précieuses secondes pour en chausser un", 6, NULL, NULL),
(5, "Chapitre 5", 0, "La droite ?", 9, "La gauche ?", 8, NULL, NULL),
(6, "Chapitre 6", 0, "FIN ! Ton aventure, hélas, s'arrête tristement ici. Libre à toi, cependant, de ne pas rester sur cet échec et de retourner en arrière pour recommencer ton enquête et prendre, cette fois, de meilleures décisions !", 3, NULL, NULL, NULL, NULL),
(7, "Chapitre 7", 0, "FIN ! Ton aventure, hélas, s'arrête tristement ici. Libre à toi, cependant, de ne pas rester sur cet échec et de retourner en arrière pour recommencer ton enquête et prendre, cette fois, de meilleures décisions !", 3, NULL, NULL, NULL, NULL),
(8, "Chapitre 8", 0, "Aller à la suite", 10, NULL, NULL, NULL, NULL),
(9, "Chapitre 9", 0, "Continuer", 10, NULL, NULL, NULL, NULL),
(10, "Chapitre 10", 1, "Tu n'as pas d'autre choix que de réussir cette énigme, car la porte ne s'ouvrira pas d'une autre façon et les flammes seront bientôt là... Dépêche-toi !", 11, NULL, NULL, NULL, NULL),
(11, "Chapitre 11", 0, "BRAVO ! L'histoire s'arrête pour le moment ici... To be continued...", 11, NULL, NULL, NULL, NULL);