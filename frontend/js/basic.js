const searcherInput = document.querySelector("#search input")
const searcherButton = document.querySelector("#search button")
const findContainer = document.getElementById("findArts")

searcherInput.addEventListener("keydown", (e)=>{
    if (e.key == 'Enter') searcherButton.click()
})

searcherButton.addEventListener("click", ()=>console.log(0))
