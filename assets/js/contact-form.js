/**
 * Manejo del Formulario de Contacto - CODEX
 * Para FormSubmit con mensajes de éxito/error en el sitio
 */

document.addEventListener('DOMContentLoaded', function() {
    const contactForm = document.getElementById('contact-form');
    
    if (contactForm) {
        contactForm.addEventListener('submit', function(e) {
            e.preventDefault();
            
            const formData = new FormData(this);
            const loading = this.querySelector('.loading');
            const errorMessage = this.querySelector('.error-message');
            const sentMessage = this.querySelector('.sent-message');
            const submitBtn = this.querySelector('button[type="submit"]');
            
            // Mostrar loading
            loading.style.display = 'block';
            errorMessage.style.display = 'none';
            sentMessage.style.display = 'none';
            submitBtn.disabled = true;
            
            // Enviar con fetch
            fetch(this.action, {
                method: 'POST',
                body: formData,
                headers: {
                    'Accept': 'application/json'
                }
            })
            .then(response => {
                loading.style.display = 'none';
                submitBtn.disabled = false;
                
                if (response.ok) {
                    sentMessage.style.display = 'block';
                    this.reset();
                    
                    // Ocultar mensaje después de 5 segundos
                    setTimeout(() => {
                        sentMessage.style.display = 'none';
                    }, 5000);
                } else {
                    throw new Error('Error en el envío');
                }
            })
            .catch(error => {
                loading.style.display = 'none';
                submitBtn.disabled = false;
                errorMessage.style.display = 'block';
                errorMessage.textContent = 'Hubo un error al enviar tu mensaje. Por favor intenta nuevamente o contáctanos directamente a campospaolaj11@gmail.com';
            });
        });
    }
});
