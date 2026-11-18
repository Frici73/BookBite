const searcherInput = document.querySelector("#search input")
const searcherButton = document.querySelector("#search button")
const findContainer = document.getElementById("findArts")

searcherInput.addEventListener("keyup", (e)=>{
    if (e.key == 'Enter') {searcherButton.click()}
    
    if(searcherInput.value !== "" && findContainer.classList.contains("hide")) findContainer.classList.remove("hide")
    else if (searcherInput.value === "" && !findContainer.classList.contains("hide")) findContainer.classList.add("hide")
})

searcherButton.addEventListener("click", ()=>{
    // activity
})
