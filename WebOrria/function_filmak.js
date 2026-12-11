var peli1 = document.getElementById("peli1");
var peli2 = document.getElementById("peli2");
var peli3 = document.getElementById("peli3");
var peli4 = document.getElementById("peli4");

peli1.addEventListener("click", () => {
    var hilabete = Number(prompt ("Zenbat hilabeterako nahi duzu harpidetza?"));
    if (Number.isInteger(hilabete) && hilabete > 0) {
        var ordaindu = 10 * hilabete;
        alert("10 * "+ hilabete + "= " + ordaindu + "€")
       } else {
        alert("Sartu zenbaki positibo osoak.");
       }
    });

peli2.addEventListener("click", () => {
    var hilabete = Number(prompt ("Zenbat hilabeterako nahi duzu harpidetza?"));
    if (Number.isInteger(hilabete) && hilabete > 0) {
        var ordaindu = 10 * hilabete;
        alert("10 * "+ hilabete + "= " + ordaindu + "€")
       } else {
        alert("Sartu zenbaki positibo osoak.");
       }
    });

peli3.addEventListener("click", () => {
    var hilabete = Number(prompt ("Zenbat hilabeterako nahi duzu harpidetza?"));
    if (Number.isInteger(hilabete) && hilabete > 0) {
        var ordaindu = 10 * hilabete;
        alert("10 * "+ hilabete + "= " + ordaindu + "€")
       } else {
        alert("Sartu zenbaki positibo osoak.");
       }
    });

peli4.addEventListener("click", () => {
    var hilabete1 = Number(prompt ("Zenbat hilabeterako nahi duzu alokatu filma?"));
    if (Number.isInteger(hilabete) && hilabete > 0) {
        var ordaindu = 10 * hilabete1;
        alert("10 * "+ hilabete + "= " + ordaindu + "€")
       } else {
        alert("Sartu zenbaki positibo osoak.");
       }
    });