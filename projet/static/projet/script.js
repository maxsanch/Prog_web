// script permettant l'ouverture ou la fermeture des formulaires
// la verification "?" permet d'éviter de tout bloquer si la div n'est pas la

document.querySelector('#tableCreate')?.addEventListener("click", showFormTab)
document.querySelector('.plus')?.addEventListener("click", showFormTab)
document.querySelector('#AddCategoriePlus')?.addEventListener("click", showFormCat)
document.querySelector('#addUser')?.addEventListener("click", showAddUserForm)

function showFormTab() {
    document.querySelector('#tableauCreator').classList.add("show")
    document.querySelector('.cache').classList.add("show")
}

// si on clique sur la croix ou le cache ca se ferme

document.querySelector('.cache')?.addEventListener("click", closeAll)
document.querySelectorAll(".CloseForm").forEach(e => {
    e.addEventListener("click", closeAll)
})

function closeAll() {
    document.querySelectorAll(".formulaireTableaux").forEach(e => {
        e.classList.remove("show")
    })
    document.querySelector('.cache').classList.remove("show")
}

function showFormCat() {
    document.querySelector('#AddCategorie').classList.add("show")
    document.querySelector('.cache').classList.add("show")
}

document.querySelectorAll(".showCardForm").forEach(e => {
    e.addEventListener("click", showCardForm)
})

function showCardForm() {
    document.querySelector("#create-" + this.id).classList.add("show")
    document.querySelector('.cache').classList.add("show")
}

// pour avoir les membres

document.querySelector('#showMembers')?.addEventListener("click", showMembers)

function showMembers() {
    document.querySelector("#members").classList.add("show")
    document.querySelector('.cache').classList.add("show")
}

// fonction du changement de theme

const bouton = document.getElementById("toggleTheme");
const html = document.documentElement;

if (localStorage.getItem("theme") === "light") {
    html.classList.add("light");
}

function toggleTheme() {
    if (html.classList.toggle("light")) {
        localStorage.setItem("theme", "light");
    } else {
        localStorage.setItem("theme", "dark");
    }
}

bouton?.addEventListener("click", toggleTheme);

// fonction pour checker la validité des mots de passes (oui il faut que l'application soit sécurisé quand
// meme sinon c'est pas cyber...)

const champPassword = document.getElementById("password");
const ruleLength = document.getElementById("rule-length");
const ruleMajuscule = document.getElementById("rule-majuscule");
const ruleMinuscule = document.getElementById("rule-minuscule");
const ruleChiffre = document.getElementById("rule-chiffre");
const ruleCaractereSpecial = document.getElementById("rule-caractere-special");

function checkPassword() {
    const value = champPassword.value;
    ruleLength.classList.toggle("valid", value.length >= 12)
    ruleMajuscule.classList.toggle("valid", /[A-Z]/.test(value))
    ruleMinuscule.classList.toggle("valid", /[a-z]/.test(value))
    ruleChiffre.classList.toggle("valid", /[0-9]/.test(value))
    ruleCaractereSpecial.classList.toggle("valid", /[^A-Za-z0-9]/.test(value))
}

if (champPassword) {
    champPassword.addEventListener("input", checkPassword);
}

document.querySelectorAll(".editCard")?.forEach(e => {
    e.addEventListener("click", editCards)
})

// formulaire d'édition,le js permet de changer l'url pour n'avoir qu'un formulaire au lieu de trop

let editForm = document.querySelector("#editCardForm")
let editTitle = document.querySelector("#editTitle")
let editContent = document.querySelector("#editContent")

function editCards() {
    editTitle.value = this.dataset.title
    editForm.action = this.dataset.url
    editContent.value = this.dataset.content

    editForm.querySelector(".formTitle").innerHTML = "Modifier " + this.dataset.title
    editForm.querySelector("button").innerHTML = "Modifier " + this.dataset.title

    editForm.classList.add("show")
    document.querySelector(".cache").classList.add("show")
}


// permet de gérer le drag and drop, on récupère les méta datas avant
let cartes = document.querySelectorAll(".card");
let categories = document.querySelectorAll(".liste");
let tabId = document.querySelector("#tableauId")?.dataset.id

if (cartes && categories) {
    // pour les cartes on gère le drag and drop 
    cartes.forEach(carte => {
        carte.addEventListener("dragstart", function (event) {
            this.classList.add("deplacement");
        })
        carte.addEventListener("dragend", function (event) {
            this.classList.remove("deplacement");
        })
    })

    // pour chaque catégorie on met un peu de style au survole et on gère la récéption
    categories.forEach(categorie => {
        categorie.addEventListener("dragover", function (event) {
            event.preventDefault();
            categorie.classList.add("briller")
        })

        categorie.addEventListener("dragleave", function (event) {
            categorie.classList.remove("briller")
        })

        categorie.addEventListener("drop", function (event) {
            event.preventDefault();
            categorie.classList.remove("briller")
            let carteDep = document.querySelector(".deplacement");

            // si une carte est déplacée on envoie une requete au serveur pour mettre à jour
            if (carteDep) {
                fetch("/changeCategory/" + tabId + "/" + categorie.dataset.id + "/" + carteDep.dataset.id, {
                    method: "POST",
                    headers: {
                        "X-CSRFToken": document.querySelector('[name=csrfmiddlewaretoken]').value
                    }
                });
            }
        });
    })
}

// écouter les événements server afin de modifier l'affichage en directe 
let socket = null;

if (tabId) {
    const protocol = window.location.protocol === "https:" ? "wss:" : "ws:";

    socket = new WebSocket(
        `${protocol}//${window.location.host}/ws/tableau/${tabId}/`
    );

    socket.onmessage = function (event) {
        const data = JSON.parse(event.data);

        if (data.type === "card_moved") {
            const carte = document.querySelector(
                `.card[data-id="${data.card_id}"]`
            );

            const categorie = document.querySelector(
                `.liste[data-id="${data.category_id}"]`
            );

            if (carte && categorie) {
                categorie.querySelector(".cards").appendChild(carte);
            }
        }
    };
}

function showAddUserForm() {
    document.querySelector(".cache").classList.add("show")
    document.querySelector("#formForUsers").classList.add("show")
}

// fermer les notification en haut de l'écran quadn une action est faite
document.querySelector(".closePopUp")?.addEventListener("click", closePopUp)
function closePopUp() {
    document.querySelector(".notification").classList.add("hidden")
}

// gérer l'ouverture et fermeture du menu
document.querySelector('.smallIcon')?.addEventListener("click", fermerMenu)
function fermerMenu() {
    document.querySelector(".page-cards").classList.toggle("menu-closed")
}

// fonction pour changer le theme dans les préférences

const boutonTheme = document.querySelectorAll(".theme-choice-inline")
function updateTheme() {
    const currentTheme = html.classList.contains("light") ? "light" : "dark";

    boutonTheme.forEach(bouton => {
        bouton.classList.toggle("active", bouton.dataset.theme === currentTheme);
    })
}
boutonTheme.forEach(bouton => {
    bouton.addEventListener("click", () => {
        if (bouton.dataset.theme === "light") {
            html.classList.add("light");
        } else {
            html.classList.remove("light");
        }

        localStorage.setItem("theme", bouton.dataset.theme);
        updateTheme();
    });
});

updateTheme();

// Faire en sorte que sur mobile le menu soit fermé par défaut (plus ergo)
document.addEventListener("DOMContentLoaded", () => {
    const pageCards = document.querySelector(".page-cards");
    if (window.matchMedia("(max-width: 700px)").matches) {
        pageCards.classList.add("menu-closed");
    }
});

// pour upload une photo
const photo = document.querySelector("#photo");
const photoForm = document.querySelector("#photo-form");

function uploadPhoto() {
    photoForm.submit();
}

if (photo) {
    photo.addEventListener("change", uploadPhoto);
}

// Suppression du compte
document.querySelector("#suppression")?.addEventListener("click", showDeleteAccount)

function showDeleteAccount() {

    document.querySelector("#deleteAccountForm").classList.add("show")
    document.querySelector(".cache").classList.add("show")
}