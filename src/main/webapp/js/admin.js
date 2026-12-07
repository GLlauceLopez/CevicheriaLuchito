const bars = [...document.querySelectorAll('.bar')];
const max = Math.max(1, ...bars.map(b => Number(b.dataset.total) || 0));
bars.forEach(b => { b.style.width = `${100 * (Number(b.dataset.total) || 0) / max}%`; });

const filtro=document.querySelector('#filtroProductos');
function filtrar(){document.querySelectorAll('[data-activo]').forEach(p=>p.hidden=filtro.value!=='todos'&&p.dataset.activo!==filtro.value);}
if(filtro){filtro.addEventListener('change',filtrar);filtrar();}
