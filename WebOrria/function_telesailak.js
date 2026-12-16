var tel1 = document.getElementById("tel1");
var tel2 = document.getElementById("tel2");
var tel3 = document.getElementById("tel3");
var tel4 = document.getElementById("tel4");

tel1.addEventListener("click", () => {
    var hilabete = Number(prompt ("Zenbat hilabeterako nahi duzu alokatu telesaila?"));
    if (Number.isInteger(hilabete) && hilabete > 0) {
        var ordaindu = (hilabete * hilabete) + hilabete + 2;
        alert(hilabete + "^2 + " + hilabete + " + 2 " + "= " + ordaindu + "€")
       } else {
        alert("Sartu zenbaki positibo osoak.");
       }
    });

tel2.addEventListener("click", () => {
    var hilabete = Number(prompt ("Zenbat hilabeterako nahi duzu alokatu telesaila?"));
    if (Number.isInteger(hilabete) && hilabete > 0) {
        var ordaindu = (hilabete * hilabete) + hilabete + 2;
        alert(hilabete + "^2 + " + hilabete + " + 2 " + "= " + ordaindu + "€")
       } else {
        alert("Sartu zenbaki positibo osoak.");
       }
    });

tel3.addEventListener("click", () => {
    var hilabete = Number(prompt ("Zenbat hilabeterako nahi duzu alokatu telesaila?"));
    if (Number.isInteger(hilabete) && hilabete > 0) {
        var ordaindu = (hilabete * hilabete) + hilabete + 2;
        alert(hilabete + "^2 + " + hilabete + " + 2 " + "= " + ordaindu + "€")
       } else {
        alert("Sartu zenbaki positibo osoak.");
       }
    });

tel4.addEventListener("click", () => {
    var hilabete = Number(prompt ("Zenbat hilabeterako nahi duzu alokatu telesaila?"));
    if (Number.isInteger(hilabete) && hilabete > 0) {
        var ordaindu = (hilabete * hilabete) + hilabete + 2;
        alert(hilabete + "^2 + " + hilabete + " + 2 " + "= " + ordaindu + "€")
       } else {
        alert("Sartu zenbaki positibo osoak.");
       }
    });