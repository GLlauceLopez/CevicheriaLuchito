document.querySelectorAll("[data-cambio]").forEach(function (boton) {
            boton.addEventListener("click", function () {
                const controles = boton.closest(".controles");
                const entrada = controles.querySelector(".cantidad");

                const cantidad = Number(entrada.value);
                const cambio = Number(boton.dataset.cambio);

                if (!Number.isSafeInteger(cantidad) || cantidad < 0) {
                    entrada.reportValidity();
                    return;
                }

                const nuevaCantidad = Math.max(0, cantidad + cambio);

                if (Number.isSafeInteger(nuevaCantidad)) {
                    entrada.value = nuevaCantidad;
                }
            });
        });