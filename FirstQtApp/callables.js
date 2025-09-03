function getTwentyColorNames() {
    return [
        "Red", "Green", "Blue", "Yellow", "Purple",
        "Cyan", "Orange", "Lime", "Crimson", "SkyBlue",
        "Violet", "Navy", "Teal", "SeaGreen", "RoyalBlue",
        "Coral", "Maroon", "Gray", "Silver", "Gold"
    ];
}

function getRandomColor() {
    const colors = [
                     "Red", "Green", "Blue", "Yellow", "Purple", "Gray",
                     "Cyan", "Orange", "Lime", "Crimson", "SkyBlue",
                     "Violet", "Navy",  "SeaGreen", "RoyalBlue",
                     "Coral", "Maroon", "Silver", "Gold", "Teal"
    ];
    const randomIndex = Math.floor(Math.random() * colors.length);
    return colors[randomIndex];
}

function getCityNames() {
    return[
        "Paris",
        "London",
        "Rome",
        "Newyork",
        "Tokyo",
        "Dubai",
        "Istanbul",
        "Barcelona",
        "Singapore",
        "Sydney",
        "Beijing",
        "Amsterdam",
        "Berlin",
        "Riodijaneiro",
        "Cairo",
        "Hongkong",
        "Bangkok",
        "Seoul",
        "Prague",
        "Venice"
    ];
}
