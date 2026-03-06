import 'package:flutter/material.dart';

final Map<String, List<String>> classicPlayers = {
  "Fácil": [
    "Lionel Messi", "Cristiano Ronaldo", "Neymar Jr.", "Kylian Mbappé", "Luis Suárez",
    "Erling Haaland", "Antoine Griezmann", "Gareth Bale", "Eden Hazard", "Gerard Piqué",
    "Paul Pogba", "Ángel Di María", "Sergio Agüero", "Iker Casillas", "Sergio Ramos",
    "Edinson Cavani", "Marcelo Vieira", "Toni Kroos", "Sadio Mané", "Virgil van Dijk"
  ],
  "Medio": [
    "Luka Modric", "Robert Lewandowski", "Karim Benzema", "Mohamed Salah", "Harry Kane",
    "Kevin De Bruyne", "Raheem Sterling", "Sergio Busquets", "Thomas Müller", "Heung-min Son",
    "Alisson Becker", "Thibaut Courtois", "Jan Oblak", "Phil Foden", "N’Golo Kanté",
    "Joshua Kimmich", "Trent Alexander-Arnold", "Marquinhos", "Rúben Dias", "Bruno Fernandes",
    "João Félix", "Kai Havertz", "Casemiro", "Rodri Hernández", "Frenkie de Jong",
    "Bernardo Silva", "Jack Grealish", "Romelu Lukaku", "Marco Verratti", "Federico Valverde"
  ],
  "Difícil": [
    "Paulo Dybala", "Riyad Mahrez", "Khvicha Kvaratskhelia", "Enzo Fernández", "Federico Chiesa",
    "Sandro Tonali", "Nicolò Barella", "Raphinha Belloli", "Gabriel Martinelli", "Dušan Vlahović",
    "Pedri González", "Gavi Páez", "Ronald Araújo", "Julián Álvarez", "Lautaro Martínez",
    "Victor Osimhen", "Jamal Musiala", "Bukayo Saka", "Aurélien Tchouaméni", "Rafael Leão",
    "Alexis Mac Allister", "Declan Rice", "Jude Bellingham", "Florian Wirtz", "Josko Gvardiol",
    "Pau Torres", "Sergej Milinković-Savić", "Christopher Nkunku", "Gonçalo Ramos", "Domenico Berardi",
    "Yeremy Pino", "Moussa Diaby", "Martin Ødegaard", "Ismaël Bennacer", "Éder Militão",
    "Achraf Hakimi", "Jules Koundé", "Diogo Jota", "Antony Matheus", "Christian Pulisic",
    "Luis Díaz", "Kim Min-jae", "Ciro Immobile", "Mason Mount", "Youri Tielemans",
    "Gabriel Jesus", "Tammy Abraham", "Nicolo Zaniolo", "Piero Hincapié", "Fabio Vieira"
  ]
};

final Map<String, List<String>> legendPlayers = {
  "Fácil": [
    "Pelé", "Diego Maradona", "Zinedine Zidane", "Ronaldo Nazário", "Johan Cruyff",
    "Franz Beckenbauer", "Alfredo Di Stéfano", "Ferenc Puskás", "Michel Platini", "Lev Yashin",
    "Eusébio", "George Best", "Bobby Charlton", "Gerd Müller", "Paolo Maldini",
    "Lothar Matthäus", "Marco van Basten", "Ruud Gullit", "Ronaldinho", "David Beckham"
  ],
  "Medio": [
    "Thierry Henry", "Kaká", "Steven Gerrard", "Frank Lampard", "Andrea Pirlo",
    "Carles Puyol", "Xavi Hernández", "Andrés Iniesta", "Didier Drogba", "Samuel Eto'o",
    "Francesco Totti", "Alessandro Del Piero", "Paolo Rossi", "Gabriel Batistuta", "Rivaldo",
    "Roberto Baggio", "Sócrates", "Zico", "Oliver Kahn", "Peter Schmeichel", "Kenny Dalglish",
    "Demetrio Albertini", "Giuseppe Signori", "Hristo Stoichkov", "Pavel Nedvěd", "Gheorghe Hagi",
    "Michael Laudrup", "Enzo Scifo", "Jean-Pierre Papin", "Jürgen Klinsmann"
  ],
  "Difícil": [
    "Fernando Redondo", "Rui Costa", "Davor Šuker", "Preben Elkjær", "Gaetano Scirea",
    "Roberto Carlos", "Lilian Thuram", "Jairzinho", "Karl-Heinz Rummenigge", "Günter Netzer",
    "Paul Breitner", "Rivelino", "Falcao", "Sandro Mazzola", "Roberto Mancini",
    "Hugo Sánchez", "Marco Tardelli", "Dino Zoff", "Gianluigi Buffon", "Roberto Ayala",
    "Javier Zanetti", "Diego Simeone", "Ariel Ortega", "Enzo Francescoli", "Omar Sivori",
    "Carlos Valderrama", "Jorge Valdano", "Mario Kempes", "Fernando Torres", "Álvaro Morata",
    "Iker Muniain", "David Villa", "Guti", "Raúl González", "Xabi Alonso",
    "Juan Román Riquelme", "Andrés D'Alessandro", "Martín Palermo", "Gabriel Batistuta", "Diego Forlán",
    "Didier Deschamps", "Patrick Vieira", "Claude Makélélé", "Marcel Desailly", "Fabien Barthez",
    "Bixente Lizarazu", "Laurent Blanc", "Zoumana Camara", "Youri Djorkaeff", "Florent Malouda"
  ]
};

final List<String> specialPlayers = [
  "Huascar", "Leandro", "Einar", "Octa", "Leito", "Tania", "Rocha", "Ivonne",
  "Marvin", "Chelazo", "Laguna", "luciana yahuita", "Sergio arias", "Dilan", "Figueroa",
  "raquel", "yamil cardenas",  "inge chavez", "rodri rivera", "mau rivera", "pacheco",
  "ariana", "pardo", "parrado", "alina", "july", "fer mattos", "jimmy sex",
  "adrian(John pork)", "manuel mendoza (tigre)", "santi toro", "nachito(tanias)", "adriana (amiga diego)",
   "pabon", "kevin tapia", "chesmin", "josh", "Jose"
];

final List<String> specialThemes = [
  "Música 🎵", 
  "Videojuegos 🎮", 
  "Películas y Series 🎬", 
  "Fútbol ⚽",
];

List<String> usedSpecialPlayers = [];
bool preventRepeatSpecial = false;

class PlayerRole {
  final bool isImpostor;
  final String roleName;
  final String prefix;
  PlayerRole({required this.isImpostor, required this.roleName, required this.prefix});
}