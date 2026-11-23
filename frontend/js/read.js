const pageUI = document.getElementById("pages")
let pageIndex = 0
let title = ""

pageUI.addEventListener("keyup", (e) => {
    if (e.key == "Escape") {
        // activity

        return
    }

    if (e.key == "ArrowRight") pageIndex++
    else if (e.key == "ArrowLeft" && pageIndex > 0) pageIndex--
    else return

    // activity
    localStorage.setItem(title, pageIndex)
})

// on page load
document.addEventListener("DOMContentLoaded", ()=> {
    title = localStorage.getItem("<reading>")

    let page = localStorage.getItem(title)
    pageIndex = page == null ? 0 : page

    // load pages
})
