// Se ejecuta antes de cada escenario. Lo que devuelve queda como variables globales
function fn() {
  // Entorno activo: por defecto "dev". Se cambia con -Dkarate.env=otro
  var env = karate.env || 'dev';

  var config = {
    env: env,
    baseUrl: 'https://api.practicesoftwaretesting.com',
    userEmail: 'customer3@practicesoftwaretesting.com',
    // La contraseña NO está escrita aquí: se lee de una variable de entorno de tu equipo
    userPass: java.lang.System.getenv('TOOLSHOP_PASS')
  };

  // Tiempos máximos de espera, en milisegundos
  karate.configure('connectTimeout', 10000);
  karate.configure('readTimeout', 15000);

  // Oculta token y contraseña en consola y reporte (ver MascaraLog.java)
  var Mascara = Java.type('toolshop.util.MascaraLog');
  karate.configure('logModifier', new Mascara());

  return config;
}
