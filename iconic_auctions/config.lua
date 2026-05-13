Config = {}

Config.Main = {
    Vehiclecoords = vec4(-595.7921, -1133.8219, 22.1790, 268.6633),
    AuctionCoords = vec3(-598.7802, -1136.7612, 21.7393), -- target coords
    BlipCoords = vec3(-599.0883, -1137.0133, 23.1320),
    radius = 25,
    command = 'createAuction',
}

Config.Clientlabels = {
    auctionCreator = "Auction Creator",
    vehiclePlate = "Vehicle Registration",
    vehiclePlateDescription = "Enter the Vehicle Registration",
    startingPrice = "Starting Price",
    startingPriceDescription = "Set the starting bid price",
    raiseAmount = "Raise Amount",
    raiseAmountDescription = "Minimum raise amount",
    startAuction = "Start Auction",
    stopAuction = "Stop Auction",
    auctionWon = "Auction Won By: ",
    yourBid = "Your Bid",
    amount = "Amount",
    amountDescription = "You must have sufficient funds in the bank or in cash.",
    startingPriceUI = "Starting Price: $",
    raiseUI = "Raise: $",
}

Config.Serverlabels = {
    CannotGiveSmallerNumber = "You cannot enter a smaller number",
    NotEnoughMoney = "You don't have enough money",
    MinimumOutbid = "The minimum outbid amount is",
    NoOwnedVehicle = "There is no such vehicle that you own",
    CarTransferred = "The car has been transferred to the new owner",
    NewOwnerNotification = "You are the new owner of the vehicle with registration plate ",
}
