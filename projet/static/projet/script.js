// script peermettant l'ouverture ou la fermeture des formulaires

// la verification permet d'éviter de tout bloquer si la div n'est pas la (cela ne devrait pas arriver, mais soyons prudents)
document.querySelector('#tableCreate')?.addEventListener("click", showFormTab)
document.querySelector('.plus')?.addEventListener("click", showFormTab)
document.querySelector('#AddCategoriePlus')?.addEventListener("click", showFormCat)

function showFormTab () {
    document.querySelector('#tableauCreator').classList.add("show")
    document.querySelector('.cache').classList.add("show")
}

document.querySelector('.cache')?.addEventListener("click", closeAll)
document.querySelectorAll(".CloseForm").forEach(e => {
    e.addEventListener("click", closeAll)
})

function closeAll () {
    document.querySelectorAll(".formulaireTableaux").forEach(e => {
        e.classList.remove("show")
    })
    document.querySelector('.cache').classList.remove("show")
}

function showFormCat () {
    document.querySelector('#AddCategorie').classList.add("show")
    document.querySelector('.cache').classList.add("show")
}

document.querySelectorAll(".showCardForm").forEach(e => {
    e.addEventListener("click", showCardForm)
})

function showCardForm() {
    document.querySelector("#create-"+this.id).classList.add("show")
    document.querySelector('.cache').classList.add("show")
}

document.querySelector('#showMembers')?.addEventListener("click", showMembers)

function showMembers () {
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

bouton.addEventListener("click", toggleTheme);


// fonction pour checker la validité des mots de passes (oui il faut que l'application soit sécurisé quand
// meme sinon c'est pas cyber...)

const champPassword = document.getElementById("password");
const ruleLength= document.getElementById("rule-length");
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

if (champPassword){
    champPassword.addEventListener("input", checkPassword);
}

document.querySelectorAll(".editCard")?.forEach(e => {
    e.addEventListener("click", editCards)
})

let editForm = document.querySelector("#editCardForm")
let editTitle = document.querySelector("#editTitle")
let editContent = document.querySelector("#editContent")

function editCards() {
    editTitle.value = this.dataset.title
    editForm.action = this.dataset.url
    editContent.value = this.dataset.content
    
    editForm.querySelector("button").innerHTML = "Modifier "+this.dataset.title

    editForm.classList.add("show")
    document.querySelector(".cache").classList.add("show")
}