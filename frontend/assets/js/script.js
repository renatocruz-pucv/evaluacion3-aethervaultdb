// Definicion de variables
let allGames = []; // Aqui se guardan todos los juegos de la base de datos creada
let currentPage = 1;   // La pagina actual que se mustra al usuario
const gamesPerPage = 12;  // Cantidad de juegos que se muestran por pagina
let currentFilter = 'all';  // Por defecto esta el filtro de todos los juegos
let currentSearch = '';   // Esto es para el texto que escriba el usuario en la barra de busqueda

// Esta funcion permite cargar los juegos desde la API ubicada en el backend
async function loadGames() {
    try {
        // Le pedimos al servidor que nos de todos los juegos
        const response = await fetch('http://localhost:3000/api/juegos');
        // Pasamos esta respuesta a un formato .json
        allGames = await response.json();
        renderGames();
        setupPagination();
    } catch (error) {
        // Si hay error al cargar los juegos de la base de datos, se mostrara un mensaje de error, para el feedback del usuario
        console.error('Error cargando juegos:', error);
        document.getElementById('gamesGrid').innerHTML =
            '<div class="col-12 text-center text-danger">Error cargando los juegos</div>';
    }
}

// Esta funcion permite mostrar todos los juegos de la base de datos en la pagina
function renderGames() {
    const gamesGrid = document.getElementById('gamesGrid');
    // Aqui obtenemos los videojuegos que cumplen con el filtro actual (todos los juegos, pc, switch, xbox series, movil)
    const filteredGames = filterGames();
    // Aqui calculamos desde que juego empezamo a mostrar en cada pagina (Ejemplo: Pagina 1 = 12 juegos, Pagina 2 = Siguiente juegos partiendo desde el 12)
    const startIndex = (currentPage - 1) * gamesPerPage;
    const paginatedGames = filteredGames.slice(startIndex, startIndex + gamesPerPage);

    // Si no hay videojuegos que mostrar, mostrara un mensaje de error al usuario
    if (paginatedGames.length === 0) {
        gamesGrid.innerHTML = '<div class="col-12 text-center">No se encontraron juegos</div>';
        return;
    }

    // Aqui comenzamos a construir el HTML dinamico para poder mostrar los juegos en pantalla
    let gamesHTML = '';
    for (let i = 0; i < paginatedGames.length; i++) {
        const game = paginatedGames[i];
        // Estos nos dice que por cada juego en la pagina actual... Creamos una tarjeta para el juego con su respectiva imagen y nombre
        gamesHTML += '<div class="col-lg-3 col-md-6 mb-4">' +
            '<div class="game-card h-100">' +
            '<div class="game-image-container">' +
            '<img src="' + game.url_imagen + '" ' +
            'alt="' + game.nombre + '" ' +
            'class="game-image" ' +
            'onerror="this.onerror=null; this.src=\'https://via.placeholder.com/300x400/2d3748/ffffff?text=Imagen+No+Disponible\'">' +
            '</div>' +
            '<div class="game-card-details">' +
            '<h6 class="game-title">' + game.nombre + '</h6>' +
            '<div class="game-card-platforms">' +
            getPlatformBadges(game.plataformas) +
            '</div>' +
            '</div>' +
            '</div>' +
            '</div>';
    }
    gamesGrid.innerHTML = gamesHTML;
}

// Esta funcion permite filtrar los juegos por plataforma
function filterGames() {
    const filtered = [];
    // Esto revisa todos los juegos uno por uno
    for (let i = 0; i < allGames.length; i++) {
        const game = allGames[i];
        // Aca se revisa si el juego pertenece a la plataforma que eligio el usuario para mostrar
        const platformMatch = currentFilter === 'all' ||
            game.plataformas.toLowerCase().includes(currentFilter);
        // Aca se revisa si el nombre del juego coincide con lo que el usuario escribio en la barra de busqueda
        const searchMatch = game.nombre.toLowerCase().includes(currentSearch.toLowerCase());
        // Si el juego coincide con ambas condiciones, se agrega a la lista
        if (platformMatch && searchMatch) {
            filtered.push(game);
        }
    }
    // Esto devuelve la lista de juegos que pasaron correctamente el filtro solicitado por el usuario
    return filtered;
}

// Esta funcion permite crear las etiqueta de plataformas con diferentes colores
function getPlatformBadges(platformsString) {
    // Esto separa las plataformas por comas, ya que en la Database vienen como string
    const platforms = platformsString.split(',');
    // Se asigna los nombre de las plataformas a clases CSS para luego modificar sus colores
    const badgeClasses = {
        'pc': 'badge-pc',
        'playstation': 'badge-ps5',
        'xbox': 'badge-xbox',
        'nintendo': 'badge-switch',
        'móvil': 'badge-mobile',
        'mobile': 'badge-mobile'
    };

    let badgesHTML = '';
    // Aqui creamos una etiqueta para cada plataforma
    for (let i = 0; i < platforms.length; i++) {
        const platform = platforms[i].toLowerCase().trim();
        let badgeClass = 'badge-pc';

        // Aqui determinamos que color se debe usar para cada plataforma
        if (platform.includes('playstation')) {
            badgeClass = 'badge-ps5';
        } else if (platform.includes('xbox')) {
            badgeClass = 'badge-xbox';
        } else if (platform.includes('nintendo')) {
            badgeClass = 'badge-switch';
        } else if (platform.includes('móvil') || platform.includes('mobile')) {
            badgeClass = 'badge-mobile';
        }
        badgesHTML += '<span class="platform-badge ' + badgeClass + '">' + platforms[i].trim() + '</span>';
    }
    return badgesHTML;
}

// Esta funcion se encarga de configurar los numeros de pagina
function setupPagination() {
    // Obtener los juegos filtrados para calcular el todal de paginas (cada pagina tiene maximo 12 juegos)
    const filteredGames = filterGames();
    const totalPages = Math.ceil(filteredGames.length / gamesPerPage);
    const pagination = document.getElementById('pagination');

    pagination.innerHTML = '';

    // Esto crea un numero de pagina por cada pagina necesario dependiendo de los juegos disponibles en cada caso/filtro
    for (let i = 1; i <= totalPages; i++) {
        const activeClass = i === currentPage ? 'active' : '';
        pagination.innerHTML += '<li class="page-item ' + activeClass + '">' +
            '<a class="page-link" href="#" data-page="' + i + '">' + i + '</a>' +
            '</li>';
    }

    // Si nos encontramos en la primera o ultima fila, se desabilitan estos botones para evitar su avance mas alla de lo permitido
    document.getElementById('prevPage').disabled = currentPage === 1;
    document.getElementById('nextPage').disabled = currentPage === totalPages;
}

// Configuracion de eventos al cargar la pagina
document.addEventListener('DOMContentLoaded', function () {
    loadGames();

    // Aca tomamos todos los botones de las plataformas
    const filterButtons = document.querySelectorAll('.filter-btn');
    // En este for le decimos a cada boton que hacer cuando es clickeado por el usuario
    for (let i = 0; i < filterButtons.length; i++) {
        filterButtons[i].addEventListener('click', function () {
            const allButtons = document.querySelectorAll('.filter-btn');
            for (let j = 0; j < allButtons.length; j++) {
                allButtons[j].classList.remove('active');
            }
            this.classList.add('active');
            // Aqui guardamos la plataforma que eligio el usuario
            currentFilter = this.getAttribute('data-platform');
            // Al ejecutar el filtro, volvemos a la pagina 1
            currentPage = 1;
            // Se muestran los juegos con el nuevo filtro aplicado
            renderGames();
            // Actualizamos los numeros de pagina dependiendo de los juegos totales del filtro actual
            setupPagination();
        });
    }

    // Aqui configuramos la barra de busqueda
    document.getElementById('searchInput').addEventListener('input', function () {
        // En esta parte guardamos lo que el usuario esta escribiendo
        currentSearch = this.value;
        currentPage = 1;
        // Filtramos el o los juegos que coinciden con la busqueda
        renderGames();
        setupPagination();
    });

    // Aqui configuramos el boton de retroceder pagina
    document.getElementById('prevPage').addEventListener('click', function () {
        if (currentPage > 1) {
            currentPage--;
            renderGames();
            setupPagination();
        }
    });

    // Aqui configuramos el boton de avanzar pagina
    document.getElementById('nextPage').addEventListener('click', function () {
        const filteredGames = filterGames();
        const totalPages = Math.ceil(filteredGames.length / gamesPerPage);
        if (currentPage < totalPages) {
            currentPage++;
            renderGames();
            setupPagination();
        }
    });

    // Esto nos permite avanzar entre paginas evitando que se recargue la pagina cada vez que se presiona
    document.getElementById('pagination').addEventListener('click', function (e) {
        if (e.target.classList.contains('page-link')) {
            e.preventDefault();
            currentPage = parseInt(e.target.getAttribute('data-page'));
            renderGames();
            setupPagination();
        }
    });
});
