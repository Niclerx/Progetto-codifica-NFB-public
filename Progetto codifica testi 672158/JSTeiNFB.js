document.addEventListener("DOMContentLoaded", () => {

    document.querySelectorAll(".viewer").forEach(viewer => {

        const img = viewer.querySelector("img");
        const nextBtn = viewer.querySelector(".next");
        const prevBtn = viewer.querySelector(".previous");

        const pages = viewer.dataset.images.split(",");
        let index = 0;

        nextBtn.addEventListener("click", () => {
            index = (index + 1) % pages.length;
            img.src = "foto/" + pages[index];
        });
        prevBtn.addEventListener("click", () => {
            index = (index - 1 + pages.length) % pages.length;
            img.src = "foto/" + pages[index];
        });

    });

});
