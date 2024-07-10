CREATE TABLE user (
  id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
  name VARCHAR(255) NOT NULL,
  email VARCHAR(255) NOT NULL,
  hashedPassword VARCHAR(255) NOT NULL,
  save INT,
  admin BOOLEAN DEFAULT false
) ENGINE=InnoDB DEFAULT CHARSET=UTF8MB4;

INSERT INTO `user` VALUES (1,'Admin', 'admin@admin.fr','$argon2id$v=19$m=65536,t=5,p=1$JvUeRISXzJlRxSj+LTG2qQ$k22+I+Q6kc95sORXJDXCzmf1L4ckAwYiso/hjX4VIyc', NULL, 1),
(2,'User','user@user.fr','$argon2id$v=19$m=65536,t=5,p=1$Vs3jjpmaJkv5vmD5Tt3wvg$W7usz0nor1B1DZK+zXr1NPctYsF8LXJsWSloSCVXtaY', NULL, 0);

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
(5, "<p>
  Tu sautes avec autant de puissance que tu le peux et tu parviens à agripper à
  la grille d'aération qui protège le conduit. Elle cède sous ton poids, comme
  tu l'avais prévu et dévoile un trou dans le plafond. Votre salut ?
</p>
<p>
  Tu hurles en direction de Kenji pour lui dire que tu as trouvé un moyen de
  fuir ce lieu maudit. Tu te brises presque les cordes vocales pour le prévenir
  car la sirène est de plus en plus stridente. Ton ami peine à te rejoindre. Il
  est courbé en deux et a posé une main devant sa bouche et son nez pour éviter
  de respirer le gaz.
</p>
<p>
  — C'est mortel, là-bas, t'explique-t-il, après avoir été secoué par une quinte
  de toux.
</p>
<p>Tu lui montres le conduit d'aération qui s'ouvre dans le plafond.</p>
<p>— Bien joué ! dit-il.</p>
<p>Tu ne le vois pas sourire dans la pénombre, mais tu le devines.</p>
<p>
  Tu passes le premier et tu te hisses dans le conduit. Heureusement que tu n'as
  jamais négligé le sport, à l'école, et que tu allais souvent courir avec ton
  père, avant, le dimanche ! Te voilà à quatre pattes dans cette gangue de tôle
  et d'acier. Kenji est derrière toi, il s'est lestement hissé à niveau. Enfin
  une atmosphère sans gaz ! De plus, les bruits de l'alarme sont un peu
  atténués, là-haut. Mais ça ne va pas durer, vous êtes encore loin d'être
  sortis d'affaire...
</p>
<p>
  Tu es en tête de l'expédition et tu avances rapidement. Tu fais tout de même
  attention à ne pas t'écorcher les genoux en passant sur les joints.
</p>
<p>Le conduit est une longue ligne droite pour le moment.</p>
<p>
  — Ça y est ! souffle Kenji, on a dû sortir du laboratoire... On n'est plus
  au-dessus !
</p>
<p>
  En effet, à travers une grille, sous vos genoux, vous distinguez les aspects
  d'une nouvelle pièce. Ici, pas de gaz, mais ça ne vaut pas mieux : il y a un
  début d'incendie et de grandes flammes rouges et orange vont bientôt s'élever
  à votre hauteur.
</p>
<p>— Avance ! hurle Kenji.</p>
<p>Tu accélères encore le rythme car le conduit est brûlant sous tes paumes.</p>
<p>
  Une dizaine de mètres plus loin, vous arrivez à une intersection. Vous pouvez
  prendre soit vers la droite, soit vers la gauche. Tu te retournes et tu lis
  sur le visage de ton ami qu'il te laisse choisir. C'est du pile ou face, non ?
</p>
<p>
  Pas sûr. À droite, le conduit est obscur. À gauche, il y a comme une lueur
  rosâtre, tout au fond...
</p>
<p>Quelle direction vas-tu choisir ?</p>", 0, "La droite ?", 9, "La gauche ?", 8, NULL, NULL),
(6, "<p>
  Tu fonces en direction de l'armoire vitrée qui contient les deux masques. Mais
  elle est verrouillée, protégée par un code de sécurité... Le boîtier à dix
  chiffres te nargue un peu. Tu ne vas pas te laisser abattre pour autant, car
  tu es persuadé que votre salut passe par ces deux masques. Tu testes la
  résistance de la vitre en tapant dessus avec ton poing fermé. En fait, il
  s'agit de plexiglas, et non de verre. Est-ce une bonne nouvelle ? Pas sûr, car
  il y a des plastiques bien plus solides que le verre. Il faudrait que tu
  trouves un marteau, ou au moins un objet qui te permette de casser cette
  maudite protection...
</p>
<p>— Qu'est-ce que tu fais ? hurle Kenji. Viens plutôt m'aider !</p>
<p>
  Tu abats ton poing une dernière fois, mais la protection ne se fissure même
  pas. Inutile d'insister.
</p>
<p>
  Trouver un objet. Un marteau, une agrafeuse, une paire de ciseaux... Quelque
  chose qui ferait l'affaire...
</p>
<p>
  Tu slalomes entre les bureaux et les paillasses pour tenter de trouver cet
  objet. Mais le gaz se diffuse de plus en plus rapidement et, ton esprit tout
  entier consacré à tes recherches, tu ne penses même pas à bloquer ta
  respiration de temps en temps.
</p>
<p>Tu sens que ton esprit vacille. Tu vois de plus en plus flou. Tu titubes.</p>
<p>Un marteau... Des ciseaux... Une...</p>
<p>
  Tu t'affales sur un bureau. L'air te manque. Tu n'as même plus la force
  d'appeler Kenji.
</p>
<p>Et tu perds connaissance.</p>", 0, "FIN ! Ton aventure, hélas, s'arrête tristement ici. Libre à toi, cependant, de ne pas rester sur cet échec et de retourner en arrière pour recommencer ton enquête et prendre, cette fois, de meilleures décisions !", 3, NULL, NULL, NULL, NULL),
(7, "<p>
  Kenji a raison : qui te dit que tu parviendras à ouvrir la vitre qui protège
  les masques ? Tu vas perdre de précieuses secondes, et mieux vaut allier ta
  force, ton courage et ta détermination à ceux de ton ami pour parvenir à
  forcer la porte principale du laboratoire et à regagner la jungle. Après, il
  sera temps pour vous de réfléchir aux conséquences de votre expédition
  nocturne...
</p>
<p>— Aide-moi ! implore Kenji. Là...</p>
<p>
  Il hurle pour couvrir le son de la sirène et t'indique la poignée de la porte.
</p>
<p>
  — On va pousser ensemble pour tenter d'ouvrir un espace. J'ai repéré un
  cylindre en métal sur une paillasse, plus loin... En faisant pression, on peut
  réussir à faire éclater la porte !
</p>
<p>Vous pouvez au moins l'espérer.</p>
<p>
  Alors tu prends la poignée du bas à pleines mains, tandis que Kenji saisit la
  partie du haut. Et vous poussez de toutes vos forces.
</p>
<p>Ça frémit un peu... Ça bouge. Mais ça ne s'ouvre pas encore.</p>
<p>— Allez ! hurle Kenji.</p>
<p>Et tu cries à ton tour pour te donner du courage.</p>
<p>
  Le hic, dans tout ça, et après votre seconde tentative infructueuse, c'est que
  vos efforts répétés vous demandent chaque fois de reprendre votre
  respiration... Et vous inhalez alors du gaz... beaucoup de gaz... trop de gaz
  ! Ta vision devient floue, ta tête te tourne et tes forces t'abandonnent. Tu
  vois Kenji reculer en titubant avant s'étaler sur le sol, inconscient.
</p>
<p>Et tu ne tardes pas à le rejoindre...</p>", 0, "FIN ! Ton aventure, hélas, s'arrête tristement ici. Libre à toi, cependant, de ne pas rester sur cet échec et de retourner en arrière pour recommencer ton enquête et prendre, cette fois, de meilleures décisions !", 3, NULL, NULL, NULL, NULL),
(8, "<p>
  Cette lueur rosâtre t'inspire l'espoir... Tu préfères cela à l'obscurité, non
  ? Si ce n'est pas là le début d'un incendie, évidemment... Mais tu as déjà
  pris à gauche, et Kenji te suit de près. Vous ne pourrez plus reculer !
</p>

<p>
  Le regard fixé sur ce point lumineux, tu continues ton avancée. Et tu
  constates après à peine une minute que tu as certainement choisi la bonne
  direction. Car la chaleur a diminué, la sirène ne s'est pas éteinte, mais son
  bruit s'est estompé, et il n'y a plus aucune trace de gaz là où vous vous
  trouvez à présent.
</p>

<p>
  — Bravo, Darius ! s'enthousiasme Kenji. Tu es un vrai chef. Tu nous as sortis
  d'un drôle de bazar...
</p>

<p>
  Toi, tu te gardes bien d'être aussi triomphant que ton camarade. Bon, c'est
  dans son caractère. Mais toi, tu sais bien que tant que vous n'êtes pas sortis
  du laboratoire, tant que vous n'êtes pas à l'air libre, aux abords de la
  jungle d'Isla Nublar, rien n'est gagné...
</p>

<p>
  Quelques mètres plus loin, une grille d'aération se présente sur votre droite.
  Une pièce qui ressemble à un bureau se trouve derrière. Tu te débarrasses de
  la grille d'un puissant coup de pied et tu sautes à pieds joints sur le
  bureau. Des papiers s'éparpillent dans tous les sens autour de toi, mais tu
  n'en as que faire. Kenji t'imite. L'alarme est bien moins stridente, ici, mais
  cela ne signifie pas que tout est de nouveau sous contrôle. Si Kenji a permis
  à un virus informatique de s'infiltrer, le pire est peut-être à craindre...
  Mais tu dois rester optimiste.
</p>

<p>
  Vous sortez du bureau et tu avises un plan accroché sur un mur. Cela te permet
  de repérer la bonne direction à prendre ! Vous vous ruez dans un même
  mouvement vers la porte de sortie du bâtiment.
</p>", 0, "Aller à la suite", 10, NULL, NULL, NULL, NULL),
(9, "<p>
  Cette lueur dans le conduit de gauche ne te dit rien qui vaille. Elle a tout
  l'air de signifier que l'incendie déclaré dans la pièce que vous venez de
  passer s'est propagé ailleurs dans le bâtiment et que si vous n'aviez pas pris
  à droite, vous vous seriez dirigés tout droit vers une fournaise mortelle.
  Kenji a l'air d'être d'accord avec toi, et il accélère, lui aussi.
</p>

<p>
  Déjà que votre avancée se passait dans le noir... Là, après une dizaine de
  mètres, vous ne voyez vraiment plus rien. C'est en vous fiant aux sons, et aux
  sons seulement, que vous devez vous repérez. Le conduit se présente sous la
  forme d'une ligne droite interminable. Et puis vous devez obliquer à droite,
  puis à gauche, puis encore à droite... Heureusement, ce n'est pas un
  labyrinthe, car il n'est pas possible de vous perdre : vous suivez là un
  chemin unique. En espérant qu'il ne vous ramène pas... au laboratoire ! Ce
  serait l'horreur.
</p>

<p>
  Après un énième virage, au bout d'un temps qui vous a paru comme une éternité,
  une lumière surgit d'une grille un peu plus loin, située sur votre gauche.
  Vous vous approchez prudemment et... ô, miracle ! vous apercevez à travers les
  stries la porte principale du laboratoire, celle qui vous permettra d'en
  sortir et de vous réfugier dans la jungle !
</p>

<p>— Tu es un champion, Darius, soume Kenji. Bravo, mon pote !</p>

<p>
  Mais toi, tu crieras victoire une fois que vous serez sortis. .. Et quand tu
  auras la certitude que l'intrusion de ton ami sur l'ordinateur du docteur Wu
  n'a pas provoqué des catastrophes en série sur l'île !
</p>

<p>
  Tu enlèves la grille d'aération d'un puissant coup de pied et tu bondis hors
  du conduit. Kenji te suit. Après vous être dégourdi les jambes, vous foncez en
  direction de la porte principale.
</p>

<p>Plus qu'un obstacle avant de retrouver l'air libre !</p>", 0, "Continuer", 10, NULL, NULL, NULL, NULL),
(10, "<p>
  Personne de ce côté du laboratoire, ni de l'autre côté, sur le terre-plein, à
  l'extérieur. On dirait que personne n'a entendu l'alarme... Vous n'avez pas
  encore croisé ni même aperçu le moindre adulte depuis le déclenchement de
  l'alerte. Cela ne te dit rien qui vaille mais, une fois encore, il faut
  reléguer cette pensée négative dans un coin de ton esprit et te concentrer sur
  le présent...
</p>

<p>
  Car il vous faut sortir à tout prix du laboratoire ! Derrière vous, à
  mi-hauteur du couloir principal que vous avez emprunté à l'aller, de grosses
  flammes soufflent dans votre direction. L'incendie se propage à une vitesse
  folle !
</p>

<p>
  Tu entends Kenji pester derrière toi car la carte magnétique dérobée à Dave ne
  semble pas fonctionner.
</p>

<p>
  — Le système a réinitialisé toutes les demandes d'accès en confinant le
  laboratoire ! Comment va-t-on faire ?
</p>

<p>
  Tu ne sais pas quoi répondre à ton ami. Tu n'oses pas croiser son regard comme
  tu n'oses pas regarder les flammes progresser vers toi à toute allure...
</p>

<p>— Regarde ! dit Kenji. Il y a un boîtier à droite de la porte !</p>

<p>
  Tu te précipites à ses côtés et tu distingues en effet un petit boîtier dont
  les touches numérotées de O à 9 clignotent toutes. Au-dessus du boîtier figure
  un œuf de dinosaure éclos. Qu'est-ce que cela peut bien signifier ?
</p>

<p>
  Ton cerveau fonctionne à toute vitesse. Tu réfléchis pour tenter de trouver
  une signification à cet œuf... Et si, pour déclencher l'ouverture de la porte,
  il fallait que tu tapes le nombre d'œufs qui étaient en train d'éclore dans la
  salle principale du laboratoire que vous avez visité avec Kenji ? Ça se tente,
  non ?
</p>

<p>
  Te rappelles-tu ce nombre ? Fais appel à ta mémoire visuelle ou bien à tes
  souvenirs en retournant en arrière... Libre à toi, du moment que tu trouves le
  nombre exact !
</p>", 1, "Tu n'as pas d'autre choix que de réussir cette énigme, car la porte ne s'ouvrira pas d'une autre façon et les flammes seront bientôt là... Dépêche-toi !", 11, NULL, NULL, NULL, NULL),
(11, "<p>
  Oui ! C'est bien onze œufs de dinosaure qui étaient en train d'éclore dans le
  laboratoire ! Ta mémoire ne t'a jamais joué de vilains tours et, fort
  heureusement, ce n'est pas à cet instant crucial qu'elle allait te trahir !
</p>

<p>
  Kenji te bouscule lorsqu'il s'aperçoit que la porte du laboratoire s'ouvre en
  délivrant son petit chuintement habituel. Mais si c'est une première victoire,
  cela ne signifie pas que tout est gagné pour autant !
</p>

<p>
  — Viens ! dit Kenji. Suis moi... On retourne au camp pour prévenir les autres
  et voir avec Dave et Roxie ce qu'on peut tenter pour remettre en route le
  système informatique de l'île... On réussira, nous n'avons pas le choix !
</p>

<p>
  Mais à peine ton ami a-t-il terminé sa phrase qu'un puissant rugissement
  s'élève sur votre droite. Puis un second. Et un troisième. Ce sont des cris de
  dinosaures, tu en es certain. .. Des cris de tyrannosaures même. Et ils n'ont
  pas l'air d'être franchement de bonne humeur !
</p>

<p>
  C'est à cet instant que tu prends conscience que la manœuvre de Kenji a
  forcément semé le chaos dans l'île tout entière. Si les portes des enclos se
  sont ouvertes, alors... les créatures circulent à présent en liberté sur Isla
  Nublar !
</p>

<p>
  — Regarde ! crie Kenji que tu avais vu frissonner lorsqu'il avait entendu le
  râle des bêtes.
</p>

<p>
  Il te montre un point à l'horizon. Une lueur d'incendie, là encore. Et une
  autre sur votre gauche, une autre sur votre droite... Est-ce la station de
  monorail près du port ? Ou bien le dôme des ptérodactyles ? Impossible de te
  repérer, tu es désorienté après cette course dans le conduit d'aération...
</p>

<p>
  Ton camarade a l'air de s'être enfin rendu compte de son imprudence dans le
  bureau de Wu. Pourquoi a- t-il cherché à pirater l'ordinateur du célèbre
  scientifique ? Vous étiez venus pour faire une petite visite de
  reconnaissance, rien de plus ! Mais il est trop tard pour éprouver des regrets
  ou des remords.
</p>

<p>
  — Je ne sais pas si on passe au camp, annonce Kenji. Il faut absolument
  trouver le docteur Wu au plus vite, lui seul est capable de restaurer son
  ordinateur à l'aide de la clé USB de secours qu'il garde toujours sur lui. II
  doit se trouver dans le dôme des ptérodactyles, c'est dans la partie
  résidentielle du dôme qu'il dort...
</p>
<p>Tu fronces les sourcils. Comment Kenji peut-il être aussi sûr de lui ?</p>

<p>
  — Tu crois que j'ai le temps de t'expliquer, Darius ? Je t'ai déjà dit que mon
  père avait investi une fortune sur cette île... Et il m'a confié quelques
  secrets !
</p>

<p>
  OK. Alors vous devez foncer sans attendre vers le dôme. En espérant ne pas
  trouver de trop dangereux obstacles sur votre route !
</p>

<p>
  — Tu en penses quoi, toi ? demande ton ami. On passe prévenir les autres
  membres de la colo, ou...
</p>

<p>
  Kenji n'a pas le temps de terminer sa phrase car l'impensable vient de se
  produire. Tandis que vous vous trouviez sur le terre-plein du laboratoire, à
  la lisière de la jungle, une nuée de ptérodactyles a surgi des arbres puis
  s'est mise à piquer dans votre direction. Le plus large d'entre eux a alors
  ouvert ses griffes, a volé en rase- mottes au-dessus de vous et a agrippé
  Kenji par son sweat-shirt.
</p>

<p>
  Le temps de t'apercevoir de la manœuvre, ton ami est déjà haut dans le ciel,
  prisonnier des griffes de la créature. Tu ne l'entends même pas hurler !
</p>

<p>
  Tu as l'impression que ton cœur s'arrête et tu tombes à genoux sous le choc de
  l'émotion. La nuée a disparu derrière les arbres, en direction du dôme. De
  leur dôme qui a dû s'ouvrir sous l'effet de la manœuvre informatique de
  Kenji... La lune n'éclaire pas cette partie du ciel. Tu te retrouves seul, le
  laboratoire en flammes derrière toi, la jungle plongée dans l'obscurité.
</p>

<p>
  Pourtant, tu ne dois pas te laisser abattre, non ! Ce n'est pas le moment. Tu
  as deux bonnes raisons à présent de te rendre au dôme des ptérodactyles, à
  l'autre bout de l'île : trouver le docteur Wu et sa clé USB... et délivrer
  Kenji, prisonnier de ces bêtes.
</p>

<p>Tu dois réagir. Et vite.</p>", 0, "BRAVO ! L'histoire s'arrête pour le moment ici... To be continued...", 11, NULL, NULL, NULL, NULL);