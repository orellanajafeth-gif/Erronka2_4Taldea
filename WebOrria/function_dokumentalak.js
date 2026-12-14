var dok1 = document.getElementById("dok1");
var dok2 = document.getElementById("dok2");
var dok3 = document.getElementById("dok3");
var dok4 = document.getElementById("dok4");

dok1.addEventListener("click", () => {
    var hilabete = Number(prompt ("Zenbat hilabeterako nahi duzu alokatu dokumentala?"));
    if (Number.isInteger(hilabete) && hilabete > 0) {
        var ordaindu = 10 * hilabete;
        alert("10 * "+ hilabete + "= " + ordaindu + "€")
       } else {
        alert("Sartu zenbaki positibo osoak.");
       }
    });

dok2.addEventListener("click", () => {
    var hilabete = Number(prompt ("Zenbat hilabeterako nahi duzu alokatu dokumentala?"));
    if (Number.isInteger(hilabete) && hilabete > 0) {
        var ordaindu = 10 * hilabete;
        alert("10 * "+ hilabete + "= " + ordaindu + "€")
       } else {
        alert("Sartu zenbaki positibo osoak.");
       }
    });

dok3.addEventListener("click", () => {
    var hilabete = Number(prompt ("Zenbat hilabeterako nahi duzu alokatu dokumentala?"));
    if (Number.isInteger(hilabete4) && hilabete > 0) {
        var ordaindu = 10 * hilabete;
        alert("10 * "+ hilabete + "= " + ordaindu + "€")
       } else {
        alert("Sartu zenbaki positibo osoak.");
       }
    });

dok4.addEventListener("click", () => {
    var hilabete = Number(prompt ("Zenbat hilabeterako nahi duzu alokatu dokumentala?"));
    if (Number.isInteger(hilabete) && hilabete > 0) {
        var ordaindu = 10 * hilabete;
        alert("10 * "+ hilabete + "= " + ordaindu + "€")
       } else {
        alert("Sartu zenbaki positibo osoak.");
       }
    });