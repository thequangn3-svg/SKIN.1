
local tbTable = GameMain:GetMod("_ModifierScript");
local tbModifier = tbTable:GetModifier("Male_Model_Change_Lua_2112");
local skin = {
{n = 1 ,Mod = "Mod/Npc/Male/cjc/CJC.FBX" ,CHName = "[color=#66CD00]陈靖仇[/color]",Role = "Spr/Npc/CJC.png"},
{n = 2 ,Mod = "Mod/Npc/Male/hr/heran.FBX" ,CHName = "[color=#66CD00]古月[/color]",Role = "Spr/Npc/guyue.png"},
{n = 3 ,Mod = "Mod/Npc/Male/lj/lj.FBX" ,CHName = "[color=#66CD00]李靖[/color]",Role = "Spr/Npc/xx.png"},
{n = 4 ,Mod = "Mod/Npc/Male/lxy/lxy.FBX" ,CHName = "[color=#66CD00]李逍遥[/color]",Role = "Spr/Npc/lxy.png"},
{n = 5 ,Mod = "Mod/Npc/Male/st/st.FBX" ,CHName = "[color=#66CD00]剑仙[/color]",Role = "Spr/Npc/LuoJie.png"},
{n = 6 ,Mod = "Mod/Npc/Male/stz/jjx.FBX" ,CHName = "[color=#66CD00]酒剑仙[/color]",Role = "Spr/Npc/jjx.png"},
{n = 7 ,Mod = "Mod/Npc/Male/ywt/ywt.FBX" ,CHName = "[color=#66CD00]宇文拓[/color]",Role = "Spr/Npc/ywt.png"},
{n = 8 ,Mod = "Mod/Npc/Male/cl/cl.FBX" ,CHName = "[color=#66CD00]重楼[/color]",Role = "Spr/Npc/cl.png"},
{n = 9 ,Mod = "Mod/Npc/Male/hysg/xhjx.FBX" ,CHName = "[color=#66CD00]红衣[/color]",Role = "Spr/Npc/xhjx.png"},
{n = 10 ,Mod = "Mod/Npc/Male/qb/QB.FBX" ,CHName = "[color=#66CD00]七宝[/color]",Role = "Spr/Npc/QB.png"},
{n = 11 ,Mod = "Mod/Npc/Male/hfz/hfz.FBX" ,CHName = "[color=#66CD00]蓝衣[/color]",Role = "Spr/Npc/hfz.png"},
{n = 12 ,Mod = "Mod/Npc/Male/xs/xs.FBX" ,CHName = "[color=#66CD00]血衣[/color]",Role = "Spr/Npc/xs.png"},
{n = 13 ,Mod = "Mod/Npc/Male/qw/qw.FBX" ,CHName = "[color=#66CD00]紫发[/color]",Role = "Spr/Npc/qw.png"},
{n = 14 ,Mod = "Mod/Npc/Male/lm/lm.FBX" ,CHName = "[color=#66CD00]紫衣[/color]",Role = "Spr/Npc/lm.png"},
{n = 15 ,Mod = "Mod/Npc/Male/ys/ys.FBX" ,CHName = "[color=#66CD00]白衣[/color]",Role = "Spr/Npc/ys.png"},
{n = 16 ,Mod = "Mod/Npc/Male/xcx/xcx.FBX" ,CHName = "[color=#66CD00]猛男[/color]",Role = "Spr/Npc/ys.png"},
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




























