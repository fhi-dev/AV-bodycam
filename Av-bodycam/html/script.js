
const bodycam = document.getElementById("bodycam");
const playerName = document.getElementById("playerName");
const timeBox = document.getElementById("time");

window.addEventListener("message", function(event) {
    const data = event.data;

    if (data.action === "show") {
        bodycam.style.display = "block";
        playerName.innerHTML = data.name;
    }

    if (data.action === "hide") {
        bodycam.style.display = "none";
    }
});

setInterval(() => {
    const date = new Date();

    const time =
        date.getHours().toString().padStart(2, "0") + ":" +
        date.getMinutes().toString().padStart(2, "0") + ":" +
        date.getSeconds().toString().padStart(2, "0");

    timeBox.innerHTML = time;
}, 1000);