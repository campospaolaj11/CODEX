/**
 * CODEX Chatbot - Sistema de respuestas inteligente
 */

(function() {
  'use strict';

  // Base de conocimientos del chatbot
  const knowledgeBase = {
    'qué es codex': {
      response: '🎯 CODEX es una aplicación innovadora diseñada para enseñarte Python de manera fácil y divertida. Combina teoría, práctica y proyectos reales para que domines uno de los lenguajes más demandados.',
      quickReplies: ['¿Cómo funciona?', '¿Es gratis?', 'Características']
    },
    'cómo descargar': {
      response: '📲 Puedes descargar CODEX haciendo clic en el botón "DESCARGAR" en la parte superior de la página. Está disponible para Android, iOS y Windows. ¡Es completamente gratis!',
      quickReplies: ['Requisitos', '¿Cuánto pesa?', 'Soporte']
    },
    'por qué python': {
      response: '🐍 Python es uno de los lenguajes más populares porque:\n• Es fácil de aprender\n• Tiene múltiples aplicaciones (IA, web, ciencia de datos)\n• Gran comunidad y recursos\n• Excelentes oportunidades laborales',
      quickReplies: ['¿Qué aprenderé?', 'Niveles', 'Certificado']
    },
    'características': {
      response: '⭐ CODEX incluye:\n• Ejercicios prácticos interactivos\n• Evaluación automatizada de código\n• Proyectos del mundo real\n• 3 niveles de dificultad\n• Retroalimentación instantánea\n• Aprende en solo 15 min/día',
      quickReplies: ['¿Cómo empezar?', 'Contacto', 'Precios']
    },
    'cómo funciona': {
      response: '🚀 CODEX funciona así:\n1️⃣ Instalas la app\n2️⃣ Eliges tu nivel (principiante, intermedio, avanzado)\n3️⃣ Aprendes con lecciones interactivas\n4️⃣ Practicas con ejercicios reales\n5️⃣ Construyes proyectos increíbles',
      quickReplies: ['Descargar', '¿Cuánto tiempo?', 'Ayuda']
    },
    'requisitos': {
      response: '💻 Requisitos mínimos:\n• Android 8.0+ / iOS 13+ / Windows 10+\n• 100 MB de espacio libre\n• Conexión a internet (para sincronización)\n• ¡Muchas ganas de aprender! 😊',
      quickReplies: ['Descargar ahora', 'Características']
    },
    'precio': {
      response: '🎁 ¡CODEX es GRATIS! Queremos que todos tengan acceso al aprendizaje de Python. Sin costos ocultos, sin suscripciones. Solo descarga y empieza a aprender.',
      quickReplies: ['Descargar', '¿Hay anuncios?']
    },
    'contacto': {
      response: '📧 Puedes contactarnos por:\n• Email: somoscodex2023@gmail.com\n• Teléfono: (+52) 464-199-0036\n• Instagram: @somos_codex\n• Facebook: CODEX\n\nO usa el formulario en la sección de contacto abajo 👇',
      quickReplies: ['Ir a contacto', 'Redes sociales']
    },
    'niveles': {
      response: '🎓 CODEX tiene 3 niveles:\n\n🟢 PRINCIPIANTE: Sintaxis básica, variables, estructuras de control\n🟡 INTERMEDIO: Funciones, OOP, manejo de archivos\n🔴 AVANZADO: Librerías, APIs, proyectos complejos',
      quickReplies: ['¿Cuánto tarda?', 'Certificado']
    },
    'tiempo': {
      response: '⏱️ Con CODEX puedes:\n• Aprender lo básico en 2-4 semanas\n• Completar nivel intermedio en 2-3 meses\n• Dominar Python en 6 meses\n\n¡Solo 15 minutos al día! ⚡',
      quickReplies: ['Empezar ahora', 'Características']
    },
    'ayuda': {
      response: '🆘 ¿Necesitas ayuda?\n\n1️⃣ Revisa las preguntas frecuentes abajo\n2️⃣ Envíanos un mensaje en la sección de contacto\n3️⃣ Escríbenos a somoscodex2023@gmail.com\n4️⃣ Síguenos en redes sociales\n\n¡Estamos aquí para ti! 💙',
      quickReplies: ['Contacto', 'FAQ', 'Tutorial']
    },
    'certificado': {
      response: '🎖️ ¡Sí! Al completar cada nivel recibes un certificado digital que puedes compartir en LinkedIn y agregar a tu CV. ¡Demuestra tus habilidades!',
      quickReplies: ['Niveles', 'Descargar']
    },
    'default': {
      response: '🤔 Interesante pregunta. Te recomiendo:\n\n• Explorar nuestra página para más información\n• Contactarnos directamente\n• Revisar la sección de preguntas frecuentes\n\n¿En qué más puedo ayudarte?',
      quickReplies: ['¿Qué es CODEX?', 'Características', 'Contacto', 'FAQ']
    }
  };

  // Palabras clave para búsqueda inteligente
  const keywords = {
    codex: ['codex', 'app', 'aplicación', 'aplicacion', 'plataforma'],
    descargar: ['descargar', 'download', 'instalar', 'bajar', 'obtener'],
    python: ['python', 'lenguaje', 'programación', 'programacion', 'código', 'codigo'],
    características: ['características', 'caracteristicas', 'funciones', 'features', 'incluye', 'tiene'],
    funciona: ['funciona', 'funcionamiento', 'como', 'cómo', 'usar', 'utilizar'],
    requisitos: ['requisitos', 'necesito', 'necesita', 'compatibilidad', 'versión', 'version'],
    precio: ['precio', 'costo', 'gratis', 'free', 'pagar', 'pago', 'cuanto', 'cuánto'],
    contacto: ['contacto', 'contactar', 'email', 'teléfono', 'telefono', 'mensaje'],
    niveles: ['niveles', 'nivel', 'dificultad', 'principiante', 'intermedio', 'avanzado'],
    tiempo: ['tiempo', 'cuánto', 'cuanto', 'tarda', 'duración', 'duracion', 'rápido', 'rapido'],
    ayuda: ['ayuda', 'soporte', 'support', 'problema', 'error'],
    certificado: ['certificado', 'diploma', 'título', 'titulo', 'acreditación', 'acreditacion']
  };

  // Elementos del DOM
  const chatbotToggle = document.getElementById('chatbot-toggle');
  const chatbotContainer = document.getElementById('chatbot-container');
  const chatbotClose = document.getElementById('chatbot-close');
  const chatbotMessages = document.getElementById('chatbot-messages');
  const chatbotInput = document.getElementById('chatbot-input');
  const chatbotSend = document.getElementById('chatbot-send');
  const chatbotBadge = document.querySelector('.chatbot-badge');

  // Estado del chatbot
  let isOpen = false;
  let messageCount = 0;

  // Abrir/Cerrar chatbot
  chatbotToggle.addEventListener('click', () => {
    toggleChatbot();
  });

  chatbotClose.addEventListener('click', () => {
    toggleChatbot();
  });

  function toggleChatbot() {
    isOpen = !isOpen;
    chatbotContainer.classList.toggle('chatbot-closed');
    
    if (isOpen) {
      chatbotInput.focus();
      chatbotBadge.style.display = 'none';
      messageCount = 0;
    }
  }

  // Enviar mensaje
  chatbotSend.addEventListener('click', sendMessage);
  chatbotInput.addEventListener('keypress', (e) => {
    if (e.key === 'Enter') {
      sendMessage();
    }
  });

  // Respuestas rápidas
  document.addEventListener('click', (e) => {
    if (e.target.classList.contains('quick-reply')) {
      const reply = e.target.getAttribute('data-reply');
      chatbotInput.value = reply;
      sendMessage();
    }
  });

  function sendMessage() {
    const message = chatbotInput.value.trim();
    
    if (message === '') return;

    // Agregar mensaje del usuario
    addMessage(message, 'user');
    chatbotInput.value = '';

    // Mostrar indicador de escritura
    showTypingIndicator();

    // Simular tiempo de respuesta
    setTimeout(() => {
      removeTypingIndicator();
      const response = getResponse(message);
      addMessage(response.text, 'bot', response.quickReplies);
    }, 800 + Math.random() * 400);
  }

  function addMessage(text, sender, quickReplies = null) {
    const messageDiv = document.createElement('div');
    messageDiv.className = `chatbot-message ${sender}-message`;

    const contentDiv = document.createElement('div');
    contentDiv.className = 'message-content';
    contentDiv.textContent = text;

    if (quickReplies && quickReplies.length > 0) {
      const repliesDiv = document.createElement('div');
      repliesDiv.className = 'quick-replies';
      
      quickReplies.forEach(reply => {
        const button = document.createElement('button');
        button.className = 'quick-reply';
        button.setAttribute('data-reply', reply);
        button.textContent = reply;
        repliesDiv.appendChild(button);
      });
      
      contentDiv.appendChild(repliesDiv);
    }

    messageDiv.appendChild(contentDiv);
    chatbotMessages.appendChild(messageDiv);
    
    // Scroll al último mensaje
    chatbotMessages.scrollTop = chatbotMessages.scrollHeight;

    // Notificación si está cerrado
    if (!isOpen && sender === 'bot') {
      messageCount++;
      chatbotBadge.textContent = messageCount;
      chatbotBadge.style.display = 'flex';
    }
  }

  function showTypingIndicator() {
    const typingDiv = document.createElement('div');
    typingDiv.className = 'chatbot-message bot-message typing-indicator-container';
    typingDiv.innerHTML = `
      <div class="message-content">
        <div class="typing-indicator">
          <span></span>
          <span></span>
          <span></span>
        </div>
      </div>
    `;
    chatbotMessages.appendChild(typingDiv);
    chatbotMessages.scrollTop = chatbotMessages.scrollHeight;
  }

  function removeTypingIndicator() {
    const typingIndicator = document.querySelector('.typing-indicator-container');
    if (typingIndicator) {
      typingIndicator.remove();
    }
  }

  function getResponse(message) {
    const normalizedMessage = message.toLowerCase()
      .normalize("NFD")
      .replace(/[\u0300-\u036f]/g, ""); // Remover acentos

    // Buscar coincidencias exactas primero
    for (const [key, data] of Object.entries(knowledgeBase)) {
      if (key !== 'default' && normalizedMessage.includes(key.replace(/ /g, ''))) {
        return {
          text: data.response,
          quickReplies: data.quickReplies || []
        };
      }
    }

    // Buscar por palabras clave
    for (const [category, words] of Object.entries(keywords)) {
      for (const word of words) {
        if (normalizedMessage.includes(word)) {
          const data = knowledgeBase[category];
          if (data) {
            return {
              text: data.response,
              quickReplies: data.quickReplies || []
            };
          }
        }
      }
    }

    // Respuesta por defecto
    return {
      text: knowledgeBase.default.response,
      quickReplies: knowledgeBase.default.quickReplies
    };
  }

  // Saludos personalizados según la hora
  function getGreeting() {
    const hour = new Date().getHours();
    if (hour < 12) return '¡Buenos días! ☀️';
    if (hour < 18) return '¡Buenas tardes! 🌤️';
    return '¡Buenas noches! 🌙';
  }

  // Mensaje de bienvenida después de 3 segundos
  setTimeout(() => {
    if (!isOpen) {
      messageCount = 1;
      chatbotBadge.textContent = messageCount;
      chatbotBadge.style.display = 'flex';
    }
  }, 3000);

})();
