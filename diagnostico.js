const archivos = [
  "07-arrays/07-arrays.js", // Ajusta esta ruta según tu estructura real
  // Puedes agregar más rutas si lo necesitas
];

archivos.forEach((ruta) => {
  fetch(ruta)
    .then((response) => {
      if (!response.ok) {
        console.error(`❌ Error al cargar ${ruta}: Código ${response.status}`);
      } else {
        console.log(`✅ Archivo cargado correctamente: ${ruta}`);
      }
    })
    .catch((error) => {
      console.error(`⚠️ Fallo inesperado al cargar ${ruta}:`, error);
    });
});
