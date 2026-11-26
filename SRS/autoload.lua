-- For better examples see any function like:
--   function SR.exportRadio...(_data)
-- in file DCS-SimpleRadioStandalone.lua

SRSpp = {}
SRSpp.VUHF = {
    name = "SRS++ V/UHF",
    freq = 251.0 * 1000000,
    modulation = 0,
    secFreq = 243.0 * 1000000,
    volume = 1.0,
    freqMin = 115 * 1000000,
    freqMax = 399.975 * 1000000,
    volMode = 1,
    freqMode = 1,
    expansion = true,
    encKey = 1,
    encMode = 1 -- FC3 Gui Toggle + Gui Enc key setting
}

---@param oldFunc fun(_data: table, SR: table): table
---@param ids integer[]
---@param template table
---@return fun(_data: table, SR: table): table
function SRSpp.setRadio(oldFunc, ids, template)
    return function(_data, SR)
        _data = oldFunc(_data, SR)

        -- Additional Radios
        for _, v in ipairs(ids) do
            _data.radios[v] = template
        end
        return _data
    end
end

local result = { }

function result.register(SR)
    SR.exporters["CH-47Fbl1"] = SRSpp.setRadio(SR.exporters["CH-47Fbl1"], {6}, SRSpp.VUHF)
    SR.exporters["Ka-50"] = SRSpp.setRadio(SR.exporters["Ka-50"], {5,6}, SRSpp.VUHF)
    SR.exporters["Ka-50_3"] = SRSpp.setRadio(SR.exporters["Ka-50_3"], {5,6}, SRSpp.VUHF)
    SR.exporters["Mi-24P"] = SRSpp.setRadio(SR.exporters["Mi-24P"], {5,6}, SRSpp.VUHF)
    SR.exporters["Mi-8MT"] = SRSpp.setRadio(SR.exporters["Mi-8MT"], {5,6}, SRSpp.VUHF)

    SR.log("SRS++ patch applied")
end

return result
