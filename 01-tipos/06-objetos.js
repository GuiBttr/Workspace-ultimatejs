//Tipod de refencia

/* Que son los objetos los objetos son una agrupcion de datos que hacen sentido tenerlos juntos 

*/ 

//Personaje
let nombre = "Tanjiro";
let anime = "Demon Slayer";
let edad = 16;

let personaje = {
    nombre: "Tanjiro", // Par llave - valor (nombre es la llave y valor es el nombre Tanjiro )
    anime: "Demon Slayer",
    edad: 16, 
};

console.log(personaje); //accederv al objeto
console.log(personaje.nombre); //Accerder a una propiedad
console.log(personaje['anime']); // acceder a a una propiedad de un objeto, notacio de parentesis cuadrado

//Notacion de punto asignar un nuevo valor 
personaje.edad = 13;

let llave = 'edad';
personaje[llave] = 16;


delete personaje.anime; 

console.log(personaje);