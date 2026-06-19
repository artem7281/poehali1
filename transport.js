async function loadTransport(type){

const response =
await fetch(
`http://localhost/project/backend/api/transport/${type}.php`
);

const data =
await response.json();

renderTransport(data);
}

function renderTransport(data){

const map =
document.getElementById("map");

map.innerHTML="";

data.forEach(vehicle=>{

const item =
document.createElement("div");

item.className="vehicle";

item.style.left =
vehicle.x+"px";

item.style.top =
vehicle.y+"px";

item.innerHTML="🚍";

map.appendChild(item);

});

}