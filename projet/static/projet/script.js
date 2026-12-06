// script peermettant l'ouverture ou la fermeture des formulaires

// la verification permet d'éviter de tout bloquer si la div n'est pas la (cela ne devrait pas arriver, mais soyons prudents)
document.querySelector('#tableCreate').addEventListener("click", showFormTab)
document.querySelector('.plus').addEventListener("click", showFormTab)
document.querySelector('#AddCategoriePlus').addEventListener("click", showFormCat)

function showFormTab () {
    document.querySelector('#tableauCreator').classList.add("show")
    document.querySelector('.cache').classList.add("show")
}

document.querySelector('.cache').addEventListener("click", closeAll)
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

document.querySelector('#showMembers').addEventListener("click", showMembers)

function showMembers () {
    document.querySelector("#members").classList.add("show")
    document.querySelector('.cache').classList.add("show")
}