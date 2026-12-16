var basiko = document.getElementById("basiko");
var premium = document.getElementById("premium");
var familiarra = document.getElementById("familiarra");
basiko.addEventListener("click", () => {
    var hilabete = Number(prompt ("Zenbat hilabeterako nahi duzu harpidetza:"));
    if (Number.isInteger(hilabete) && hilabete > 0) {
        var ordaindu = 2.5 * hilabete;
        alert("2,5 * "+ hilabete + "= " + ordaindu + "€")
       } else {
        alert("Sartu zenbaki positibo osoak.");
       }
    })

premium.addEventListener("click", () => {
    var hilabete = Number(prompt ("Zenbat hilabeterako nahi duzu harpidetza:"));
    if (Number.isInteger(hilabete) && hilabete > 0) {
        var ordaindu = 7 * hilabete;
        alert("7 * "+ hilabete + "= " + ordaindu + "€")
       } else {
        alert("Sartu zenbaki positibo osoak.");
       }
    })

familiarra.addEventListener("click", () => {
    var hilabete = Number(prompt ("Zenbat hilabeterako nahi duzu harpidetza:"));
    if (Number.isInteger(hilabete) && hilabete > 0) {
        var ordaindu = 12 * hilabete;
        alert("12 * "+ hilabete + "= " + ordaindu + "€")
       } else {
        alert("Sartu zenbaki positibo osoak.");
       }
    })   