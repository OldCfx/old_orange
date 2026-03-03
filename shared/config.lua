Config = {}
-- Mettre le webhook dans server/main.lua afin d'avoirs les logs

Config.ItemName = 'orange'  -- Nom de l'item orange dans votre base de données
Config.ToolName = 'rake'    -- Nom de l'item râteau dans votre base de données
Config.FarmDuration = 5000  -- Durée de la récolte en millisecondes
Config.SellPrice = 15       -- Prix de vente par orange
Config.ToolPrice = 50       -- Prix d'achat du râteau
Config.MinReward = 1        -- Quantité minimale d'oranges récoltées
Config.MaxReward = 5        -- Quantité maximale d'oranges récoltées
Config.TreeCooldown = 60000 -- cooldown des arbres en millisecondes (1 min)

Config.SellPed = {
    model = 'a_m_m_farmer_01',
    coords = vector4(421.38, 6468.46, 27.81, 313.77)
}

Config.BuyPed = {
    model = 'a_m_m_rurmeth_01',
    coords = vector4(426.69, 6476.12, 27.79, 146.62)
}

Config.Locations = { -- Pos des arbres à oranges
    vector3(377.66, 6517.9, 27.38),
    vector3(377.91, 6507.01, 27.0),
    vector3(370.33, 6517.72, 27.37),
    vector3(370.35, 6506.37, 27.42),
    vector3(362.86, 6518.13, 27.29),
    vector3(363.03, 6506.17, 27.54),
    vector3(355.48, 6505.37, 27.49),
    vector3(355.61, 6517.27, 27.17),
    vector3(347.92, 6505.55, 27.81),
    vector3(339.79, 6505.36, 27.67),
    vector3(330.84, 6505.51, 27.58),
    vector3(322.07, 6505.5, 28.19),
    vector3(321.73, 6516.99, 28.13),
    vector3(330.13, 6517.06, 27.98),
    vector3(338.65, 6517.2, 27.94),
    vector3(345.49, 6530.71, 27.75),
    vector3(338.47, 6531.14, 27.57),
    vector3(329.76, 6531.07, 27.6),
    vector3(322.27, 6530.34, 28.15),
    vector3(347.87, 6517.3, 27.76),
    vector3(353.71, 6530.68, 27.41),
    vector3(360.78, 6530.99, 27.35),
    vector3(369.07, 6531.6, 27.39)
}
