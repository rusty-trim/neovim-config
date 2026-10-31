return {
    "eldritch-theme/eldritch.nvim", 
    name = "eldritch", 
    priority = 1001,
    config = function()
        require("eldritch").setup()
    end
}
