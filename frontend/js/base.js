const searcherInput = document.querySelector("#search input")
const searcherButton = document.querySelector("#search button")
const findContainer = document.getElementById("findArts")
const searchEnglish = document.getElementById("english")

searcherInput.addEventListener("keyup", (e)=>{
    if (e.key == 'Enter') {searcherButton.click()}
    console.log(e.key)
    if (searcherInput.value === "" && !findContainer.classList.contains("hide")) findContainer.classList.add("hide")
})

searcherButton.addEventListener("click", ()=>{
    if(searcherInput.value !== "" && findContainer.classList.contains("hide")) findContainer.classList.remove("hide")
})

searchEnglish.addEventListener("change", ()=> {
    localStorage.setItem("showEnglish", searchEnglish.value)
})

