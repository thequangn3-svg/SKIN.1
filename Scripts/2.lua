
local tbTable = GameMain:GetMod("_ModifierScript");
local tbModifier = tbTable:GetModifier("Female_Model_Change_Lua_2112");
local skin = {
{n = 1 ,Mod = "Mod/Npc/Female/anu/anu.FBX" ,CHName = "[color=#7FFFD4]阿奴[/color]",Role = "Spr/Npc/anu.png"},
{n = 2 ,Mod = "Mod/Npc/Female/lyr/lyr.FBX" ,CHName = "[color=#66CD00]林月如[/color]",Role = "Spr/Npc/lyr.png"},
{n = 3 ,Mod = "Mod/Npc/Female/lk/lk.FBX" ,CHName = "[color=#66CD00]龙葵[/color]",Role = "Spr/Npc/lk.png"},
{n = 4 ,Mod = "Mod/Npc/Female/yr/yr.FBX" ,CHName = "[color=#66CD00]拓跋玉儿[/color]",Role = "Spr/Npc/yr.png"},
{n = 5 ,Mod = "Mod/Npc/Female/txj/xj.FBX" ,CHName = "[color=#66CD00]唐雪见[/color]",Role = "Spr/Npc/xj.png"},
{n = 6 ,Mod = "Mod/Npc/Female/zlr/zle.FBX" ,CHName = "[color=#66CD00]赵灵儿[/color]",Role = "Spr/Npc/zle.png"},
{n = 7 ,Mod = "Mod/Npc/Female/hfmm/xh.FBX" ,CHName = "[color=#66CD00]红发妹妹[/color]",Role = "Spr/Npc/xh.png"},
{n = 8 ,Mod = "Mod/Npc/Female/lymm/lanyishaonv.FBX" ,CHName = "[color=#66CD00]蓝衣妹妹[/color]",Role = "Spr/Npc/lanyishaonv.png"},
{n = 9 ,Mod = "Mod/Npc/Female/mjmm/jl.FBX" ,CHName = "[color=#66CD00]苗疆妹妹[/color]",Role = "Spr/Npc/jl.png"},
{n = 10 ,Mod = "Mod/Npc/Female/qymm/llb.FBX" ,CHName = "[color=#66CD00]青衣妹妹[/color]",Role = "Spr/Npc/llb.png"},
{n = 11 ,Mod = "Mod/Npc/Female/zfmm/mcl.FBX" ,CHName = "[color=#66CD00]紫发妹妹[/color]",Role = "Spr/Npc/mcl.png"},
{n = 12 ,Mod = "Mod/Npc/Female/x/x.FBX" ,CHName = "[color=#66CD00]灵气妹妹[/color]",Role = "Spr/Npc/x.png"},
}



function tbModifier:Enter(modifier, npc)
	modifierName = "Female_Model_Change_"..modifier:GetDesc()
	cur = tonumber(modifier:GetDesc())
	for k,v in pairs(skin) do
		if cur == v.n then
			npc:AddNpcModPath(v.Mod)
			npc:SetFixedRolepaint(v.Role)
			world:ShowMsgBox(npc:GetName().."模型和头像变成 "..v.CHName, "Fantasy Appearance")
			npc:RemoveModifier(modifierName)
		end
	end
	if npc.view ~= nil then
		npc.view.needUpdateMod = true;
	end
end





--function tbModifier:UpdateStack(modifier, npc, add)
--end





--function tbModifier:Leave(modifier, npc)
--end






--function tbModifier:OnGetSaveData()
--end





--function tbModifier:OnLoadData(modifier, npc, tbData)
--end




























