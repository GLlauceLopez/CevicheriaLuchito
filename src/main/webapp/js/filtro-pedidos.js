const estado = document.querySelector('#filtroEstado');
const fecha = document.querySelector('#filtroFecha');
function filtrar(){document.querySelectorAll('article.pedido').forEach(p=>{p.hidden=Boolean((estado.value && p.dataset.estado!==estado.value)||(fecha.value.trim() && !p.dataset.fecha.startsWith(fecha.value.trim())));});}
estado.addEventListener('change',filtrar);fecha.addEventListener('input',filtrar);
