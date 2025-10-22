/*
y cuando nosotros referenciamos los valores dentro de las funciones estas se llaman parametros 
*/
function suma(a, b){
    console.log(arguments);
    return a + b;

}




/*
los valores que nostros les pasdamos a las funciones cuando nosdottros cuando las llamamos  se llaman argumentos
como el valor del 5 en este caso, las funciones pueden resivir multiples argumentos y multiples parametros;
*/

let resultado = suma(5, 6);
console.log(resultado);
