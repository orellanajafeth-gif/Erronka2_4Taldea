var basiko = document.getElementById("basiko");
var premium = document.getElementById("premium");
var familiarra = document.getElementById("familiarra");
basiko.addEventListener("click", () => {
    var hilabete = Number(prompt ("Zenbat hilabeterako nahi duzu harpidetza:"));
    if (Number.isInteger(hilabete) && hilabete > 0) {
        var ordaindu = 12 * hilabete;
        alert("12 * "+ hilabete + "= " + ordaindu + "€")
       } else {
        alert("Sartu zenbaki positibo osoak.");
       }
    })

premium.addEventListener("click", () => {
    var hilabete2 = Number(prompt ("Zenbat hilabeterako nahi duzu harpidetza:"));
    if (Number.isInteger(hilabete2) && hilabete2 > 0) {
        var ordaindu2 = 20 * hilabete2;
        alert("20 * "+ hilabete2 + "= " + ordaindu2 + "€")
       } else {
        alert("Sartu zenbaki positibo osoak.");
       }
    })

familiarra.addEventListener("click", () => {
    var hilabete3 = Number(prompt ("Zenbat hilabeterako nahi duzu harpidetza:"));
    if (Number.isInteger(hilabete3) && hilabete3 > 0) {
        var ordaindu3 = 35 * hilabete3;
        alert("35 * "+ hilabete3 + "= " + ordaindu3 + "€")
       } else {
        alert("Sartu zenbaki positibo osoak.");
       }
    })

    