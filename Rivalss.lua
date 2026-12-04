local _K=84
local function _D(t)local s=""for i=1,#t do s=s..string.char(t[i]~_K)end return s end
local _J=function()return true end
if not _J()then local _x=function()end _x()end
if getgenv().__AB_SESSION and type(getgenv().__AB_SESSION._ptmlz07l) == _D({50,(25+8),(43+15),55,(13+19),(26+35),(27+32),58}) then
pcall(_inmyid4() getgenv().__AB_SESSION:_ptmlz07l() end)
end
if type(gethui) ~= _D({(3+47),33,58,55,(29+3),61,59,(10+48)}) then
getgenv().gethui = _inmyid4()
local _lzhdtO0,_zxqjed1 = pcall(_inmyid4() return game:GetService(_D({(20+3),59,(36+2),49,(1+18),33,(28+33)})) end)
if _lzhdtO0 and _zxqjed1 then return _zxqjed1 end
local _dde0qa2 = game:GetService(_D({4,(7+49),(12+41),(6+39),(26+23),38,(21+18)})).LocalPlayer
return (_dde0qa2 and (_dde0qa2:FindFirstChild(_D({4,56,(6+47),(17+28),(19+30),38,(6+13),(29+4),61})) or _dde0qa2:WaitForChild(_D({4,(45+11),53,45,(37+12),(22+16),(9+10),(13+20),61})))) or game:GetService(_D({(2+2),56,(1+52),(27+18),49,(29+9),39}))
end
end
local _phzj0I3 = {_lIferb1r = {}}
do
do
local _inmyid4 __modImpl()
local _1luar15 = {}
_1luar15.traceback = _inmyid4(_jgqzcd1i)
local _lzhdtO0,_mywbcx6 = pcall(tostring, _jgqzcd1i)
return debug.traceback((_lzhdtO0 and {_mywbcx6} or {
_D({21,58,(89+27),33,58,(8+28),38,61,58,(30+2),53,(9+45),56,(38+11),116,49,(1+37),(3+35),59,(15+23),(9+107),35,53,39,(105+11),(7+31),53,61,39,(38+11),(19+29)}),
})[1], 2)
end
_1luar15.capture = _inmyid4(callback, ...)
local _lzhdtO0,_bjkjri7 = xpcall(callback, _1luar15.traceback, ...)
return (_lzhdtO0 and {nil} or {_bjkjri7})[1]
end
_inmyid4 _1luar15._fthmtz15(_olcxlmp)
return _olcxlmp:split(_D({94}))[1]
end
return table.freeze(_1luar15)
end
_inmyid4 _phzj0I3.a()
local _aifzjs8 = _phzj0I3._lIferb1r.a
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.a = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
return table.freeze({})
end
_inmyid4 _phzj0I3.b()
local _aifzjs8 = _phzj0I3._lIferb1r.b
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.b = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _1luar15 = _phzj0I3.a()
local _pyaaOu9 = (2+3)
local _0agdcqa = _D({(13+5),33,38,(30+2),60,49,(15+23),116,49,38,38,59,38,39,116,(47+3),38,(8+51),57,(96+20),(17+15),(28+32),61,(11+28),(26+90),55,59,(6+52),58,49,(24+31),32,(6+55),(29+30),58,(58+58),(43+10),38,49,(45+71),58,59,(25+7),(112+4),38,(33+16),36,(17+42),(2+36),(19+13),(45+4),(40+8),(5+117)})
local _ndIbztb = 10
local _ihwjxcc = {}
_ihwjxcc.__index = _ihwjxcc
local _lwkbI1d = {}
_inmyid4 _lwkbI1d.new(_bplhsef, _ojzytcmn)
local _u0rbpje = {
closed = false,
_ojzytcmn = _ojzytcmn,
_report = _bplhsef,
_tail = nil,
_reported = {},
_reports = 0,
}
return setmetatable(_u0rbpje, _ihwjxcc)
end
local _inmyid4 fail(_Oldexx20, _olcxlmp)
if not _olcxlmp then
return
end
local _mywbcx6 = (_Oldexx20._ojzytcmn and {
string.format(_D({15,(103+10),(23+16),(1+8),(82+34),(98+15),39}), tostring(_Oldexx20._ojzytcmn), tostring(_olcxlmp)),
} or {_olcxlmp})[1]
local _bplhsef = _Oldexx20._report
if _bplhsef then
pcall(_bplhsef, _mywbcx6)
else
warn(_mywbcx6)
end
end
local _inmyid4 unlink(_Oldexx20, _voe0muh)
if not _voe0muh._lymsuusi then
return
end
_voe0muh._lymsuusi = false
if _voe0muh._kfyuudy then
_voe0muh._kfyuudy._lvzfOwbp = _voe0muh._lvzfOwbp
end
if _voe0muh._lvzfOwbp then
_voe0muh._lvzfOwbp._kfyuudy = _voe0muh._kfyuudy
else
_Oldexx20._tail = _voe0muh._kfyuudy
end
_voe0muh._kfyuudy = nil
_voe0muh._lvzfOwbp = nil
end
local _inmyid4 dispose(_Oldexx20, cleanup)
fail(_Oldexx20, _1luar15.capture(cleanup))
end
_inmyid4 _ihwjxcc.add(self, cleanup)
if self.closed then
dispose(self, cleanup)
return _inmyid4() end
end
local _sbu1k1g = self._tail
local _voe0muh = {
cleanup = cleanup,
_kfyuudy = _sbu1k1g,
_lvzfOwbp = nil,
_lymsuusi = true,
}
if _sbu1k1g then
_sbu1k1g._lvzfOwbp = _voe0muh
end
self._tail = _voe0muh
return _inmyid4()
unlink(self, _voe0muh)
end
end
local _inmyid4 release(object)
local _avvtjyi = typeof(object)
if _avvtjyi == _D({29,(1+57),(22+17),32,53,58,(15+40),49}) then
object:Destroy()
elseif _avvtjyi == _D({6,(10+12),(3+9),(6+1),(40+15),(31+7),(31+30),(23+13),(27+5),(19+4),(3+56),58,(34+24),49,(54+1),(9+23),(1+60),59,(27+31)}) then
object:Disconnect()
elseif _avvtjyi == _D({(16+16),(13+40),(23+31),56,(7+42)}) and type(object.Destroy) == _D({(19+31),33,(14+44),(20+35),32,(31+30),(36+23),(15+43)}) then
object:Destroy()
else
object:Remove()
end
end
_inmyid4 _lwkbI1d._0Ocjin9x(_Oldexx20, object)
_Oldexx20:add(_inmyid4()
release(object)
end)
return object
end
_inmyid4 _ihwjxcc._qfrjjpj(self, _ojzytcmn)
local _qfrjjpj = _lwkbI1d.new(self._report, _ojzytcmn or self._ojzytcmn)
local _igI1cok = self:add(_inmyid4()
_qfrjjpj:close()
end)
_qfrjjpj:add(_igI1cok)
return _qfrjjpj
end
_inmyid4 _ihwjxcc.detached(self, _ojzytcmn)
return _lwkbI1d.new(self._report, _ojzytcmn or self._ojzytcmn)
end
_inmyid4 _ihwjxcc._bplhsef(self, _olcxlmp)
local _juOtrtl = _olcxlmp:match(_D({(9+1),(6+9),(4+6),94,9,(104+22)})) or _olcxlmp
if self._reported[_juOtrtl] or self._reports >= _ndIbztb then
return
end
self._reported[_juOtrtl] = true
self._reports = self._reports + 1
fail(self, _olcxlmp)
end
_inmyid4 _ihwjxcc.connect(self, _azssmmm4, callback)
local _yelvllm = {}
local _ovdurmn = _pyaaOu9
local _Odasnvo = _azssmmm4:Connect(_inmyid4(...)
if self.closed then
return
end
local _olcxlmp = _1luar15.capture(callback, ...)
if not _olcxlmp or _ovdurmn == 0 then
return
end
local _juOtrtl = _1luar15._fthmtz15(_olcxlmp)
if _yelvllm[_juOtrtl] then
return
end
_yelvllm[_juOtrtl] = true
_ovdurmn = _ovdurmn - 1
fail(self, (_ovdurmn == 0 and {
string.format(_D({(111+2),(24+15),94,(28+85),(5+34)}), tostring(_olcxlmp), tostring(_0agdcqa)),
} or {_olcxlmp})[1])
end)
self:add(_inmyid4()
_Odasnvo:Disconnect()
end)
return _Odasnvo
end
local _inmyid4 launch(self, callback, _zyIuOIc5, _uqk0ble7)
local _igI1cok = _inmyid4() end
local _Owwkzrq = coroutine.create(_inmyid4()
if self.closed then
_igI1cok()
return
end
local _olcxlmp = _1luar15.capture(callback, table.unpack(_zyIuOIc5, 1, _zyIuOIc5.n))
_igI1cok()
fail(self, _olcxlmp)
end)
if self.closed then
return _Owwkzrq
end
_igI1cok = self:add(_inmyid4()
if coroutine._dwllgnac(_Owwkzrq) == _D({(5+34),33,(24+15),(17+19),49,(7+51),(29+19),(30+19),48}) then
task.cancel(_Owwkzrq)
end
end)
local _olcxlmp = _1luar15.capture(_uqk0ble7, _Owwkzrq)
if _olcxlmp then
_igI1cok()
error(_olcxlmp, 0)
end
return _Owwkzrq
end
_inmyid4 _ihwjxcc.spawn(self, callback, ...)
return launch(self, callback, table._d1llyu83(...), _inmyid4(_Owwkzrq)
task.spawn(_Owwkzrq)
end)
end
_inmyid4 _ihwjxcc.defer(self, callback, ...)
return launch(self, callback, table._d1llyu83(...), _inmyid4(_Owwkzrq)
task.defer(_Owwkzrq)
end)
end
_inmyid4 _ihwjxcc._v0l0tje5(self, _ugnpmxc4, callback, ...)
assert(_ugnpmxc4 >= 0 and _ugnpmxc4 < math.huge, _D({(15+1),(25+24),(32+24),53,(35+10),(49+67),(54+3),33,(23+16),32,116,54,49,(96+20),(15+35),(54+7),58,61,(13+19),(8+41),116,(20+33),(52+6),48,(79+37),(36+22),(47+12),(26+32),58,(29+20),51,53,(20+12),(13+48),(21+13),49}))
return launch(self, callback, table._d1llyu83(...), _inmyid4(_Owwkzrq)
task._v0l0tje5(_ugnpmxc4, _Owwkzrq)
end)
end
_inmyid4 _ihwjxcc.close(self)
if self.closed then
return
end
self.closed = true
local _voe0muh = self._tail
while _voe0muh do
unlink(self, _voe0muh)
dispose(self, _voe0muh.cleanup)
_voe0muh = self._tail
end
end
return table.freeze(_lwkbI1d)
end
_inmyid4 _phzj0I3.c()
local _aifzjs8 = _phzj0I3._lIferb1r.c
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.c = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
_phzj0I3.b()
_phzj0I3.c()
return table.freeze({})
end
_inmyid4 _phzj0I3.d()
local _aifzjs8 = _phzj0I3._lIferb1r.d
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.d = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _1luar15 = _phzj0I3.a()
local _lwkbI1d = _phzj0I3.c()
local _ihwjxcc = {}
_ihwjxcc.__index = _ihwjxcc
_inmyid4 _ihwjxcc._comdkOu9(self, initialize)
if self._initialized or self._qbanqi6s ~= _D({(18+21),32,(30+23),(26+12),32,61,58,51}) then
return _D({(1+6),(38+11),39,(24+15),(18+43),(35+24),58,(106+10),53,56,38,49,(24+29),(13+35),45,116,39,32,53,38,(15+17),49,48,116,59,(29+9),(45+71),(30+9),32,59,36,(30+6),49,48})
end
self._initialized = true
local _olcxlmp = _1luar15.capture(initialize, self._Oldexx20)
if _olcxlmp then
self:_ptmlz07l()
return _olcxlmp
end
if self._qbanqi6s ~= _D({39,(4+28),(17+36),(2+36),32,(35+26),58,51}) or self._Oldexx20.closed then
self:_ptmlz07l()
return _D({(1+6),(44+5),(25+14),39,(54+7),(19+40),(4+54),(90+26),(25+14),33,(21+15),(14+35),38,(29+10),(25+24),48,49,(37+11)})
end
self._qbanqi6s = _D({38,(30+3),58,(30+28),(8+53),58,51})
return nil
end
_inmyid4 _ihwjxcc._ptmlz07l(self)
if self._qbanqi6s == _D({(23+16),32,(18+41),(21+15),36,(7+54),58,51}) or self._qbanqi6s == _D({39,32,59,(35+1),36,49,(6+42)}) then
return
end
self._qbanqi6s = _D({(36+3),32,59,(16+20),(15+21),61,58,(7+44)})
self._Oldexx20:close()
self._qbanqi6s = _D({(16+23),(17+15),(39+20),36,(30+6),(36+13),(9+39)})
end
local _jyiolwr = {}
_inmyid4 _jyiolwr.new(_bplhsef)
local _u0rbpje = {
_qbanqi6s = _D({(14+25),32,53,(12+26),32,(43+18),58,51}),
_Oldexx20 = _lwkbI1d.new(_bplhsef),
_initialized = false,
}
return setmetatable(_u0rbpje, _ihwjxcc)
end
return table.freeze(_jyiolwr)
end
_inmyid4 _phzj0I3.e()
local _aifzjs8 = _phzj0I3._lIferb1r.e
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.e = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
_phzj0I3.c()
_phzj0I3.e()
return table.freeze({})
end
_inmyid4 _phzj0I3.f()
local _aifzjs8 = _phzj0I3._lIferb1r.f
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.f = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
_phzj0I3.b()
_phzj0I3.d()
_phzj0I3.f()
_phzj0I3.c()
return table.freeze({})
end
_inmyid4 _phzj0I3._jeyndvjz()
local _aifzjs8 = _phzj0I3._lIferb1r._jeyndvjz
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r._jeyndvjz = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
_phzj0I3._jeyndvjz()
local _inmyid4 register(routes, _wmd0ipik, _iuhjee1h, _avvtjyi)
for _kurqhh2l, _bexlogx in _wmd0ipik do
assert(_bexlogx >= 1 and _bexlogx % 1 == 0, string.format(_D({19,53,(10+47),(36+13),116,118,113,39,118,110,116,113,39,116,61,(43+5),116,(106+7),(15+24),116,61,(38+1),(32+84),58,59,(29+3),116,(48+5),116,36,(38+21),(11+28),(37+24),32,61,(15+19),49,(47+69),61,58,(11+21),(19+30),(4+47),49,38}), tostring(_iuhjee1h._bexlogx), tostring(_avvtjyi), tostring(_bexlogx)))
local _lqldfms = routes[_bexlogx]
assert(_lqldfms == nil, string.format(_D({(5+14),(14+39),57,(33+16),116,118,(19+94),39,(66+52),(32+78),(85+31),(78+35),39,(53+63),61,48,116,(91+22),39,116,61,39,(11+105),(6+47),(30+26),(27+11),(27+22),(39+14),(2+46),45,(114+2),38,49,(35+16),61,39,(17+15),(46+3),(20+18),49,(24+24),116,(7+47),45,(44+72),118,(20+93),39,(62+56)}), tostring(_iuhjee1h._bexlogx), tostring(_avvtjyi), tostring(_bexlogx), tostring(_lqldfms and _lqldfms._bexlogx)))
routes[_bexlogx] = _iuhjee1h
end
end
local _ozhqxjt = {}
_inmyid4 _ozhqxjt.select(_hnkindju, placeId, universeId)
local _fe1iwzu = {}
local _g0xxylv,_kuffxcw = {}, {}
for _kurqhh2l, _iuhjee1h in _hnkindju do
local _bexlogx = _iuhjee1h._bexlogx
assert(_bexlogx:match(_D({(1+9),15,53,(10+111),(35+11),(4+5),(13+2),(49+4),(75+46),(36+10),100,121,109,11,121,9,(95+31),112})), string.format(
[[Game _D({(56+57),39}): the _bexlogx must use lowercase letters, digits, - or _kurqhh2l]], tostring(_bexlogx)))
assert(not _fe1iwzu[_bexlogx], string.format(_D({(7+12),(38+15),57,49,(22+94),118,113,39,118,(64+46),116,32,60,49,(112+4),(59+2),48,(83+33),(44+17),(11+28),116,(1+37),(15+34),51,(26+35),(1+38),32,(2+47),(20+18),(10+39),(44+4),(68+48),32,35,61,(32+23),49}), tostring(_bexlogx)))
assert(_iuhjee1h._lc1Old7n:match(_D({(10+103),7})), string.format(_D({19,53,(35+22),49,(24+92),118,113,39,(93+25),(95+15),116,(26+6),(15+45),49,(7+109),(26+32),53,57,(46+3),116,61,(8+31),116,54,(54+2),(29+24),(22+36),(4+59)}), tostring(_bexlogx)))
_fe1iwzu[_bexlogx] = true
register(_kuffxcw, _iuhjee1h.universeIds, _iuhjee1h, _D({(29+4),58,61,34,49,(28+10),(2+37),49}))
register(_g0xxylv, _iuhjee1h.placeIds or {}, _iuhjee1h, _D({(6+30),56,(42+11),(13+42),49}))
end
return _g0xxylv[placeId] or _kuffxcw[universeId]
end
return table.freeze(_ozhqxjt)
end
_inmyid4 _phzj0I3.h()
local _aifzjs8 = _phzj0I3._lIferb1r.h
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.h = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _1luar15 = _phzj0I3.a()
_phzj0I3._jeyndvjz()
_phzj0I3.d()
_phzj0I3.f()
local _ozhqxjt = _phzj0I3.h()
_phzj0I3.c()
local _jyiolwr = _phzj0I3.e()
local _inmyid4 replacePrevious(_ltyurt1d)
local _kfyuudy = _ltyurt1d._vuzIbe1n
if not _kfyuudy then
return nil
end
if _kfyuudy._qbanqi6s == _D({(4+35),(14+18),(24+35),36,36,(53+8),58,(23+28)}) then
return _D({(3+1),38,(40+9),34,(13+48),(20+39),(31+2),(18+21),116,(38+1),49,(27+12),(24+15),61,(50+9),58,116,61,39,116,39,(4+28),(38+23),56,56,(48+68),(32+7),32,(33+26),(19+17),36,61,58,51})
end
local _olcxlmp = _1luar15.capture(_kfyuudy._ptmlz07l, _kfyuudy)
if _olcxlmp then
return string.format(_D({(1+3),38,49,(24+10),61,59,(5+28),(5+34),(51+65),(38+1),(17+32),39,39,61,(24+35),(15+43),(96+20),50,(40+13),(17+44),56,49,(39+9),116,(16+16),59,116,39,32,(21+38),36,(13+97),116,(42+71),(36+3)}), tostring(_olcxlmp))
end
if _kfyuudy._qbanqi6s ~= _D({(3+36),32,(33+26),36,36,(24+25),(21+27)}) then
return _D({(3+1),38,(4+45),(22+12),(43+18),(57+2),33,(8+31),(97+19),(38+1),(10+39),(20+19),39,(26+35),59,(33+25),116,48,61,48,(98+18),(24+34),(26+33),32,116,39,(29+3),(45+14),(9+27)})
end
if _ltyurt1d._vuzIbe1n and _ltyurt1d._vuzIbe1n ~= _kfyuudy then
return _D({21,116,(22+36),(16+33),(29+6),49,(31+7),(48+68),39,49,(38+1),39,61,59,(8+50),116,60,(47+6),39,(100+16),(16+23),32,53,38,32,(48+1),48})
end
return nil
end
local _inmyid4 missingApis(_iuhjee1h, _bopzpg18)
local _scdjllz = {}
local _obpit110 = _iuhjee1h._obpit110 or {}
for _kurqhh2l, _lc1Old7n in _obpit110 do
if not _bopzpg18.supports(_lc1Old7n) then
table.insert(_scdjllz, _lc1Old7n)
end
end
return _scdjllz
end
local _dqkovv11 = (10+20)
local _ofwOfu12 = (109+11)
local _inmyid4 reporter(_bopzpg18, _mIlndz1f)
return _inmyid4(_olcxlmp)
_bopzpg18.log(_olcxlmp)
local _tvqupI13 = _mIlndz1f._tvqupI13
local _lvmfg114 = os.clock()
if _tvqupI13 and _lvmfg114 - _mIlndz1f._lfvyby8r >= _dqkovv11 then
_mIlndz1f._lfvyby8r = _lvmfg114
local _fthmtz15 = _1luar15._fthmtz15(_olcxlmp):sub(1, _ofwOfu12)
_1luar15.capture(_tvqupI13, string.format(_D({(3+4),(9+50),(39+18),(30+19),32,(2+58),(9+52),(11+47),(16+35),(43+73),60,61,32,116,(10+43),58,(60+56),49,38,(7+31),59,(11+27),(96+14),116,113,39,(110+6),0,60,(23+26),116,55,(27+32),(12+46),(23+16),59,56,(9+40),116,(12+48),(11+42),(5+34),(1+115),32,(14+46),49,(109+7),(20+28),(23+26),32,53,(32+29),56,39,(29+93)}), tostring(_fthmtz15)))
end
end
end
local _inmyid4 open(_oIjOrb63, _lrlacu1g, _lqldfms, _qsnewa1p, _jgqzcd1i, _mIlndz1f)
local _Ot1zos16 = _oIjOrb63.mount({
_Oldexx20 = _lqldfms:_qfrjjpj(),
_eykzngly = _oIjOrb63._bopzpg18._eykzngly,
_qsnewa1p = _qsnewa1p,
_jgqzcd1i = _jgqzcd1i,
_ptmlz07l = _inmyid4()
if not _lqldfms.closed then
_lrlacu1g:_ptmlz07l()
end
end,
log = _oIjOrb63._bopzpg18.log,
_bplhsef = reporter(_oIjOrb63._bopzpg18, _mIlndz1f),
})
_mIlndz1f._tvqupI13 = _Ot1zos16.game._tvqupI13
return _Ot1zos16
end
local _inmyid4 _rnxhkgiq(_oIjOrb63, _zbabfq1b)
local _olcxlmp = _1luar15.capture(_zbabfq1b._esjabg2c)
if _olcxlmp then
_oIjOrb63._bopzpg18.log(string.format(_D({(6+1),49,(14+18),32,61,58,(31+20),(37+2),116,55,59,(25+8),56,(35+13),116,58,(6+53),32,(97+19),(4+46),(24+37),58,(47+14),39,(12+48),116,56,(37+22),(51+2),48,(9+52),(41+17),(31+20),(29+81),(106+10),113,39}), tostring(_olcxlmp)))
end
end
local _inmyid4 prepare(_oIjOrb63, _qsnewa1p)
local _olcxlmp = _1luar15.capture(_inmyid4()
local _ft1mvx17 = _oIjOrb63._bopzpg18.prepare(_qsnewa1p)
if _ft1mvx17 then
_oIjOrb63._bopzpg18.log(string.format(_D({0,(19+41),49,(53+63),60,(18+15),54,115,(10+29),(54+62),50,(11+48),56,48,(19+30),38,(2+37),(21+95),(9+44),(18+20),49,116,(40+18),59,(6+26),116,53,56,(52+4),(105+11),(29+3),(17+43),49,(32+6),(41+8),(19+91),116,113,(23+16)}), tostring(_ft1mvx17)))
end
end)
if _olcxlmp then
_oIjOrb63._bopzpg18.log(string.format(_D({0,(47+13),(29+20),116,60,33,(11+43),115,39,116,(42+8),(18+41),56,(42+6),(18+31),38,(3+36),116,(32+23),59,(25+8),56,48,(20+96),(54+4),59,(30+2),(51+65),(53+1),49,116,57,53,(20+28),(26+23),110,116,113,(30+9)}), tostring(_olcxlmp)))
end
end
local _inmyid4 startModule(
_oIjOrb63,
_lrlacu1g,
_Oldexx20,
_iuhjee1h,
_lzkrsoaj,
_mIlndz1f
)
local _bopzpg18 = _oIjOrb63._bopzpg18
local _scdjllz = missingApis(_iuhjee1h, _bopzpg18)
if #_scdjllz > 0 then
local _0tcaot19 = table.concat(_scdjllz, _D({(19+101),(38+78)}))
_bopzpg18.log(string.format(_D({(90+23),39,(27+89),58,49,49,(20+28),(4+35),(20+96),(96+17),(2+37),(60+60),(34+82),35,60,61,(20+35),(8+52),(30+86),113,39,116,48,59,49,(20+19),(76+40),58,(35+24),(27+5),(66+50),(22+14),38,(34+25),(17+17),61,(34+14),49}), tostring(_iuhjee1h._lc1Old7n), tostring(_0tcaot19), tostring(_bopzpg18.executor)))
return {
_lc1Old7n = _iuhjee1h._lc1Old7n,
_ft1mvx17 = string.format(_D({113,39,116,48,(55+4),49,(11+28),(69+47),(54+4),(13+46),(15+17),(66+50),(25+11),(6+32),(39+20),34,(23+38),48,(13+36),116,(72+41),39,122}), tostring(_bopzpg18.executor), tostring(_0tcaot19)),
}
end
prepare(_oIjOrb63, _iuhjee1h._bexlogx)
if _Oldexx20.closed then
return nil
end
local _ldtozm1a = _Oldexx20:_qfrjjpj()
local _zbabfq1b = open(_oIjOrb63, _lrlacu1g, _ldtozm1a, {
_bexlogx = _iuhjee1h._bexlogx,
_lc1Old7n = _iuhjee1h._lc1Old7n,
}, _lzkrsoaj, _mIlndz1f)
if _Oldexx20.closed then
return nil
end
local _olcxlmp = _1luar15.capture(_iuhjee1h._comdkOu9, {
game = _bopzpg18.game,
_Oldexx20 = _ldtozm1a:_qfrjjpj(),
_zbabfq1b = _zbabfq1b.game,
log = _inmyid4(_bjkjri7)
_bopzpg18.log(string.format(_D({113,39,(3+107),116,(75+38),(5+34)}), tostring(_iuhjee1h._lc1Old7n), tostring(_bjkjri7)))
end,
_bkbzvrbn = _bopzpg18._bkbzvrbn,
services = {},
})
if _Oldexx20.closed then
return nil
end
if not _olcxlmp then
_rnxhkgiq(_oIjOrb63, _zbabfq1b)
return nil
end
_bopzpg18.log(string.format(_D({(58+55),(36+3),116,50,53,(34+27),56,(11+38),48,(38+78),32,59,(78+38),(11+28),(8+24),(7+46),(31+7),(11+21),110,(57+59),(68+45),(2+37)}), tostring(_iuhjee1h._lc1Old7n), tostring(_olcxlmp)))
_ldtozm1a:close()
return {
_lc1Old7n = _iuhjee1h._lc1Old7n,
_ft1mvx17 = string.format(_D({29,32,116,50,53,(39+22),(35+21),49,(31+17),(38+78),32,(58+1),116,(10+29),(31+1),(17+36),(5+33),32,(77+33),(15+101),113,39,122,(89+27),0,(5+55),(15+34),116,(1+49),(21+12),56,56,(49+67),(15+34),38,(5+33),(55+4),(15+23),(71+45),61,39,(67+49),(57+4),58,(13+103),(9+23),(24+36),(35+14),(80+36),55,59,58,39,59,(15+41),49,122}), tostring(_1luar15._fthmtz15(_olcxlmp))),
}
end
local _bxy1tI1c = {}
_inmyid4 _bxy1tI1c.launch(_oIjOrb63)
local _bopzpg18 = _oIjOrb63._bopzpg18
local _ltyurt1d = _bopzpg18._ltyurt1d
local _lpj1pn1e = replacePrevious(_ltyurt1d)
if _lpj1pn1e then
return nil, _lpj1pn1e
end
local _mIlndz1f = {
_tvqupI13 = nil,
_lfvyby8r = -math.huge,
}
local _lrlacu1g = _jyiolwr.new(reporter(_bopzpg18, _mIlndz1f))
_ltyurt1d._vuzIbe1n = _lrlacu1g
_lrlacu1g._Oldexx20:add(_inmyid4()
if _ltyurt1d._vuzIbe1n == _lrlacu1g then
_ltyurt1d._vuzIbe1n = nil
end
end)
local _olcxlmp = _lrlacu1g:_comdkOu9(_inmyid4(_Oldexx20)
if _bopzpg18.initialize then
_bopzpg18.initialize(_Oldexx20)
end
if _Oldexx20.closed then
return
end
prepare(_oIjOrb63, nil)
if _Oldexx20.closed then
return
end
local _iuhjee1h = _ozhqxjt.select(_oIjOrb63._hnkindju, _bopzpg18.game.placeId, _bopzpg18.game.universeId)
local _jgqzcd1i = (_iuhjee1h and {
(startModule(_oIjOrb63, _lrlacu1g, _Oldexx20, _iuhjee1h, nil, _mIlndz1f)),
} or {nil})[1]
if (_iuhjee1h and not _jgqzcd1i) or _Oldexx20.closed then
return
end
local _ijvybl1j = _oIjOrb63._ijvybl1j
if _ijvybl1j then
local _azgodz1k = startModule(_oIjOrb63, _lrlacu1g, _Oldexx20, _ijvybl1j, _jgqzcd1i, _mIlndz1f)
if not _azgodz1k or _Oldexx20.closed then
return
end
_jgqzcd1i = _jgqzcd1i or _azgodz1k
end
local _zbabfq1b = open(_oIjOrb63, _lrlacu1g, _Oldexx20, nil, _jgqzcd1i, _mIlndz1f)
if not _Oldexx20.closed then
_rnxhkgiq(_oIjOrb63, _zbabfq1b)
end
end)
if _olcxlmp then
return nil, _olcxlmp
end
return _lrlacu1g, nil
end
return table.freeze(_bxy1tI1c)
end
_inmyid4 _phzj0I3.i()
local _aifzjs8 = _phzj0I3._lIferb1r.i
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.i = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _sxbjie1l = {}
local _mcjrmf1m = require
_inmyid4 _sxbjie1l.find(_ojzytcmn, _Ovhlfp39, _wlnpInjb)
local _vuzIbe1n = _Ovhlfp39
for _kurqhh2l, _lc1Old7n in _wlnpInjb do
local _hpcfct1o = _vuzIbe1n:FindFirstChild(_lc1Old7n)
assert(_hpcfct1o, string.format(_D({(20+93),39,116,113,39,(59+57),(38+23),39,116,(13+20),58,(18+35),34,(20+33),61,(47+9),53,54,(25+31),(11+38),110,(9+107),113,(4+35),(107+9),61,39,(115+1),57,61,(16+23),39,(26+35),58,(35+16)}), tostring(_ojzytcmn), tostring(table.concat(_wlnpInjb, _D({(54+68)}))), tostring(_lc1Old7n)))
_vuzIbe1n = _hpcfct1o
end
return _vuzIbe1n
end
_inmyid4 _sxbjie1l.load(_ojzytcmn, _Ovhlfp39, _wlnpInjb)
local _qsnewa1p = _sxbjie1l.find(_ojzytcmn, _Ovhlfp39, _wlnpInjb)
assert(_qsnewa1p:IsA(_D({25,(41+18),(35+13),33,56,(15+34),(1+6),(51+4),38,61,36,(29+3)})), string.format(_D({113,(36+3),(111+5),113,39,(95+21),61,(6+33),(108+8),(41+17),(10+49),32,116,53,(8+108),(56+1),59,48,33,56,49}), tostring(_ojzytcmn), tostring(table.concat(_wlnpInjb, _D({(25+97)})))))
return _mcjrmf1m(_qsnewa1p)
end
return table.freeze(_sxbjie1l)
end
_inmyid4 _phzj0I3.j()
local _aifzjs8 = _phzj0I3._lIferb1r.j
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.j = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _inmyid4 protect(_jzjg1n1t)
if type(cloneref) ~= _D({(21+29),33,58,55,(15+17),(47+14),(15+44),58}) then
return _jzjg1n1t
end
local _lzhdtO0,_pgjgIl1q = pcall(cloneref, _jzjg1n1t)
return (_lzhdtO0 and typeof(_pgjgIl1q) == _D({29,58,(23+16),(11+21),(21+32),58,55,(4+45)}) and {_pgjgIl1q} or {_jzjg1n1t})[1]
end
local _lIferb1r = {}
local _1llbqu1s = _inmyid4(_kurqhh2l, _lc1Old7n)
local _jzjg1n1t = _lIferb1r[_lc1Old7n]
if not _jzjg1n1t then
_jzjg1n1t = protect(game:GetService(_lc1Old7n))
_lIferb1r[_lc1Old7n] = _jzjg1n1t
end
return _jzjg1n1t
end
local _ozvye01u = setmetatable({}, {__index = _1llbqu1s})
return ((table.freeze(_ozvye01u)))
end
_inmyid4 _phzj0I3.k()
local _aifzjs8 = _phzj0I3._lIferb1r.k
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.k = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _sxbjie1l = _phzj0I3.j()
local _ozvye01u = _phzj0I3.k()
local _inmyid4 find(_Ovhlfp39, _wlnpInjb)
return _sxbjie1l.find(_D({6,29,2,21,(14+10),7}), _Ovhlfp39, _wlnpInjb)
end
local _inmyid4 load(_Ovhlfp39, _wlnpInjb)
return _sxbjie1l.load(_D({(3+3),(2+27),(1+1),(8+13),(13+11),(2+5)}), _Ovhlfp39, _wlnpInjb)
end
local _inmyid4 _auvhzb7r()
return assert(_ozvye01u._vf0vcjak.LocalPlayer, _D({6,(17+12),(1+1),(15+6),24,(5+2),(2+114),24,(27+32),55,53,56,4,56,(24+29),45,49,(11+27),(99+17),(42+19),39,(13+103),33,58,(45+8),34,53,(28+33),(9+47),(42+11),(9+45),56,49}))
end
local _az1dhx1v = nil
local _inmyid4 playerScripts()
local _Ipitwq1w = _az1dhx1v
if _Ipitwq1w then
return _Ipitwq1w
end
local _hpcfct1o = find(_auvhzb7r(), {
_D({4,(34+22),53,(5+40),49,38,(4+3),(37+18),38,61,36,(13+19),39}),
})
_az1dhx1v = _hpcfct1o
return _hpcfct1o
end
local _inmyid4 client(_wlnpInjb)
local _lwrlyk1x = table._pgjgIl1q(_wlnpInjb)
table.insert(_lwrlyk1x, 1, _D({(7+18),59,(23+25),(1+32),56,(35+14),39}))
return load(playerScripts(), _lwrlyk1x)
end
local _zptqar1y = {}
_zptqar1y._auvhzb7r = _auvhzb7r
_inmyid4 _zptqar1y.controller(_lc1Old7n)
return load(playerScripts(), {
_D({(6+17),59,(37+21),(16+16),38,(28+31),56,(11+45),(18+31),38,(9+30)}),
_lc1Old7n,
})
end
_zptqar1y.client = client
local _inmyid4 under(_vayp0k95, _wlnpInjb)
local _lwrlyk1x = table._pgjgIl1q(_wlnpInjb)
table.insert(_lwrlyk1x, 1, _vayp0k95)
return find(playerScripts(), _lwrlyk1x)
end
_inmyid4 _zptqar1y.interface(_wlnpInjb)
return under(_D({1,(6+33),49,38,29,(4+54),32,49,38,50,53,55,49}), _wlnpInjb)
end
_inmyid4 _zptqar1y.asset(_wlnpInjb)
return under(_D({21,39,39,(28+21),(23+9),(27+12)}), _wlnpInjb)
end
_inmyid4 _zptqar1y.shared(_lc1Old7n)
return load(_ozvye01u.ReplicatedStorage, {
_D({25,59,(39+9),(22+11),(21+35),49,39}),
_lc1Old7n,
})
end
_inmyid4 _zptqar1y.remote(_wlnpInjb)
local _lwrlyk1x = table._pgjgIl1q(_wlnpInjb)
table.insert(_lwrlyk1x, 1, _D({(4+2),49,57,59,(23+9),49,39}))
return find(_ozvye01u.ReplicatedStorage, _lwrlyk1x)
end
_inmyid4 _zptqar1y._dhq0uz3c()
return _zptqar1y.asset({
_D({(1+1),(12+49),(6+43),(15+20),(24+1),(13+46),48,(3+46),(7+49),39}),
})
end
return table.freeze(_zptqar1y)
end
_inmyid4 _phzj0I3.l()
local _aifzjs8 = _phzj0I3._lIferb1r.l
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.l = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _1luar15 = _phzj0I3.a()
_phzj0I3._jeyndvjz()
_phzj0I3.c()
local _g0jn1a1z = {}
_inmyid4 _g0jn1a1z.new(_lc1Old7n, make)
return table.freeze({
_lc1Old7n = _lc1Old7n,
make = make,
})
end
_inmyid4 _g0jn1a1z.use(_benx0zbz, services, _jzjg1n1t, ...)
assert(not _benx0zbz.closed, string.format(_D({(16+7),53,(35+23),58,(52+7),32,(3+113),33,39,(11+38),116,113,(9+30),(60+56),(36+14),38,(26+33),(25+32),(51+65),53,116,55,(16+40),(38+21),(28+11),(27+22),(36+12),116,(35+4),55,59,(26+10),49}), tostring(_jzjg1n1t._lc1Old7n)))
local _voe0muh = services[_jzjg1n1t]
assert(not _voe0muh or not _voe0muh.initializing, string.format(_D({(21+92),(22+17),(82+34),(33+28),39,(70+46),39,(25+7),(36+25),(8+48),56,(63+53),(7+47),(9+40),(58+3),58,(39+12),(41+75),57,(2+51),(24+24),(28+21)}), tostring(_jzjg1n1t._lc1Old7n)))
if not _voe0muh then
local _Oldexx20 = _benx0zbz:detached(_jzjg1n1t._lc1Old7n)
local _rvtyhg21 = {
_ymOwsg89 = nil,
_Oldexx20 = _Oldexx20,
users = 0,
initializing = true,
}
services[_jzjg1n1t] = _rvtyhg21
local _inmyid4 discard()
if services[_jzjg1n1t] == _rvtyhg21 then
services[_jzjg1n1t] = nil
end
_Oldexx20:close()
end
local _igI1cok = _benx0zbz:add(discard)
local _lzhdtO0,_wOddxb22 = xpcall(_jzjg1n1t.make, _1luar15.traceback, _Oldexx20, services,
...)
_igI1cok()
if not _lzhdtO0 then
discard()
error(_wOddxb22, 0)
end
if _benx0zbz.closed or _Oldexx20.closed then
discard()
error(string.format(_D({(2+111),39,(39+77),(27+8),53,(17+22),116,55,(32+24),(15+44),39,(7+42),48,(1+115),(21+14),(9+51),61,56,49,116,(5+56),(9+23),116,35,53,(18+21),116,54,49,(16+45),(57+1),51,116,57,(2+51),48,(34+15)}), tostring(_jzjg1n1t._lc1Old7n)), 0)
end
_rvtyhg21._ymOwsg89, _rvtyhg21.initializing = _wOddxb22, false
_voe0muh = _rvtyhg21
end
local _zjovIp23 = _voe0muh
_zjovIp23.users = _zjovIp23.users + 1
_benx0zbz:add(_inmyid4()
_zjovIp23.users = _zjovIp23.users - 1
if _zjovIp23.users == 0 and services[_jzjg1n1t] == _zjovIp23 then
services[_jzjg1n1t] = nil
_zjovIp23._Oldexx20:close()
end
end)
return _zjovIp23._ymOwsg89
end
_inmyid4 _g0jn1a1z._ymOwsg89(_lc1Old7n)
return table.freeze({
_lc1Old7n = _lc1Old7n,
_value = nil,
})
end
_g0jn1a1z._lstufmeu = _inmyid4(services, _ymOwsg89)
return services[_ymOwsg89]
end
_inmyid4 _g0jn1a1z._jaqotuet(services, _ymOwsg89, _vuzIbe1n)
services[_ymOwsg89] = _vuzIbe1n
end
return table.freeze(_g0jn1a1z)
end
_inmyid4 _phzj0I3.m()
local _aifzjs8 = _phzj0I3._lIferb1r.m
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.m = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _g0jn1a1z = _phzj0I3.m()
local _npIfnj24 = _g0jn1a1z._ymOwsg89(_D({(21+17),(46+7),51,(17+32),54,59,32,(84+32),(37+1),49,36,59,38,(23+9)}))
local _ukbozl25 = {}
_ukbozl25._lstufmeu = _inmyid4(services)
return _g0jn1a1z._lstufmeu(services, _npIfnj24)
end
_inmyid4 _ukbozl25._jaqotuet(services, _bplhsef)
_g0jn1a1z._jaqotuet(services, _npIfnj24, _bplhsef)
end
return table.freeze(_ukbozl25)
end
_inmyid4 _phzj0I3.n()
local _aifzjs8 = _phzj0I3._lIferb1r.n
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.n = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _c00a1z26 = {}
_c00a1z26.alive = _inmyid4(_Igslm13t, _auvhzb7r)
if type(_Igslm13t) ~= _D({(7+25),53,(19+35),(9+47),(23+26)}) or type(_Igslm13t.Items) ~= _D({32,53,54,(28+28),(12+37)}) or #_Igslm13t.Items == 0 then
return false
end
local _nfrsyI27 = _auvhzb7r._rleiun6y
local _tqmnlk28 = (_nfrsyI27 and {
(_nfrsyI27:FindFirstChildOfClass(_D({(17+11),(9+24),(4+53),53,(28+30),59,(53+8),(42+6)}))),
} or {nil})[1]
return _tqmnlk28 ~= nil and _tqmnlk28.Health > 0
end
_c00a1z26.invincible = _inmyid4(_Igslm13t)
local _cl0jep29 = _Igslm13t.Entity
return type(_cl0jep29) ~= _D({(9+23),53,54,56,49}) or (_cl0jep29._invincibility_visual and true or false)
end
_c00a1z26.deflecting = _inmyid4(_Igslm13t)
local _Oz1qkn2a = _Igslm13t.EquippedItem
return type(_Oz1qkn2a) == _D({32,(32+21),54,(16+40),(31+18)}) and _Oz1qkn2a._deflect_hash and type(_Oz1qkn2a._attack_cooldown) == _D({(52+6),(15+18),57,54,(4+45),38}) and tick() < _Oz1qkn2a._attack_cooldown
end
return table.freeze(_c00a1z26)
end
_inmyid4 _phzj0I3.o()
local _aifzjs8 = _phzj0I3._lIferb1r.o
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.o = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _kfqqeb2b = {}
_inmyid4 _kfqqeb2b.new()
return {
targeted = false,
_te1dijfh = -math.huge,
_zolckafg = -math.huge,
}
end
_kfqqeb2b._lrultObm = _inmyid4(
reaction,
_hpcfct1o,
_lvmfg114,
reactionSeconds,
forgetSeconds,
suppressed
)
if _hpcfct1o and reaction._zolckafg == -math.huge then
reaction._zolckafg = _lvmfg114 + reactionSeconds
end
if not _hpcfct1o then
if reaction.targeted then
reaction._te1dijfh = _lvmfg114 + forgetSeconds
end
if reaction._te1dijfh < _lvmfg114 then
reaction._zolckafg = _lvmfg114 + reactionSeconds
end
end
local _esjabg2c = reaction._zolckafg <= _lvmfg114 and not suppressed
reaction.targeted = _hpcfct1o and _esjabg2c
return _esjabg2c
end
return table.freeze(_kfqqeb2b)
end
_inmyid4 _phzj0I3.p()
local _aifzjs8 = _phzj0I3._lIferb1r.p
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.p = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _ozvye01u = _phzj0I3.k()
local _vtxcfI2d = 9.(1+4)
local _Ihslhu2e = 5
local _xpxolj2f = nil
local _inmyid4 around()
local _vwlcdl2g = _xpxolj2f
if _vwlcdl2g then
return _vwlcdl2g
end
local _0tcaot19 = {}
for _xzjwet84 = -1, 1 do
for _udasst5k = -1, 1 do
for _0vhiza85 = -1, 1 do
if _xzjwet84 ~= 0 or _udasst5k ~= 0 or _0vhiza85 ~= 0 then
table.insert(_0tcaot19, Vector3.new(_xzjwet84, _udasst5k, _0vhiza85).Unit * _vtxcfI2d)
end
end
end
end
_xpxolj2f = _0tcaot19
return _0tcaot19
end
local _IcpoIe2h = {}
_inmyid4 _IcpoIe2h.new()
return {
_emhIuhf0 = RaycastParams.new(),
}
end
_IcpoIe2h.ignore = _inmyid4(sight, instances)
sight._emhIuhf0.FilterDescendantsInstances = instances
end
_IcpoIe2h._mfciOOei = _inmyid4(sight, _oplzeI2k, _eexnetll)
local _aetztb2i = _ozvye01u.Workspace:Raycast(_oplzeI2k, _eexnetll - _oplzeI2k, sight._emhIuhf0)
return _aetztb2i == nil, _aetztb2i
end
local _svIzmw2j = _inmyid4(sight, _ozstO0dv, _dm1zcl6n)
for _kurqhh2l, _ddpy0j8c in around()do
local _oplzeI2k = _ozstO0dv + _ddpy0j8c
if _IcpoIe2h._mfciOOei(sight, _oplzeI2k, _dm1zcl6n) then
return true, {_ozstO0dv = _oplzeI2k}
end
end
return false, nil
end
_IcpoIe2h._l1ozsq3w = _inmyid4(
sight,
_ozstO0dv,
_dm1zcl6n,
_nfrsyI27,
melee
)
if melee then
return false, nil
end
if _IcpoIe2h._mfciOOei(sight, _ozstO0dv, _dm1zcl6n) then
return true, nil
end
local _kurqhh2l,_lklnqI2m = _IcpoIe2h._mfciOOei(sight, _ozstO0dv, _ozstO0dv + Vector3.new(0,
-_Ihslhu2e, 0))
local _wtgkcy2n = (_lklnqI2m and {
_lklnqI2m.Instance,
} or {nil})[1]
if not _lklnqI2m or not _wtgkcy2n or not _wtgkcy2n:IsA(_D({(4+18),(33+20),(38+1),49,(2+2),(3+50),(37+1),(30+2)})) then
return _svIzmw2j(sight, _ozstO0dv, _dm1zcl6n)
end
local _nlrOza2o = _lklnqI2m.Distance + math.min(_wtgkcy2n.Size.Y * 0.(68+31), _vtxcfI2d - _lklnqI2m.Distance)
local _mhjOju2p = _ozstO0dv + Vector3.new(0, -_nlrOza2o, 0)
if _IcpoIe2h._mfciOOei(sight, _mhjOju2p, _dm1zcl6n) then
return true, {_ozstO0dv = _mhjOju2p}
end
local _y1olmm2q = _nfrsyI27:FindFirstChild(_D({28,(32+29),32,(19+35),(28+31),(11+33),(5+17),59,(7+41),45}))
if not _y1olmm2q or not _y1olmm2q:IsA(_D({(10+12),(33+20),(27+12),(15+34),(3+1),53,38,32})) then
return _svIzmw2j(sight, _ozstO0dv, _dm1zcl6n)
end
local _udaogg2r = Vector3.new(0, -_y1olmm2q.Size.Y / (1+1).01, 0)
if not _IcpoIe2h._mfciOOei(sight, _mhjOju2p, _y1olmm2q.Position + _udaogg2r) then
return _svIzmw2j(sight, _ozstO0dv, _dm1zcl6n)
end
return true, {
_ozstO0dv = _mhjOju2p,
_1axbll3f = _y1olmm2q,
hitOffset = _udaogg2r,
}
end
return table.freeze(_IcpoIe2h)
end
_inmyid4 _phzj0I3.q()
local _aifzjs8 = _phzj0I3._lIferb1r.q
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.q = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _c00a1z26 = _phzj0I3.o()
local _kfqqeb2b = _phzj0I3.p()
local _ozvye01u = _phzj0I3.k()
local _IcpoIe2h = _phzj0I3.q()
local _alo0Od2s,_Orcmpk2t = 1.75, 0.(13+12)
local _Isdjxv2u = table.freeze({
HitboxBody = true,
HitboxHead = true,
PhysicalHitboxHead = true,
HitboxBodySmall = true,
HitboxHeadSmall = true,
FakeMass = true,
})
local _ytaIgg2v = table.freeze({_am0I0ekv = false})
local _fanxbl2w = {}
local _ecyoti2x = _inmyid4(_Igslm13t, _lc1Old7n)
for _kurqhh2l, _Oz1qkn2a in _Igslm13t.Items do
if _Oz1qkn2a.Name == _lc1Old7n then
return true
end
end
return false
end
local _OOw1p12y = _inmyid4(_Igslm13t, _nyizjzgq, _ozstO0dv, _rIzty03g)
if _c00a1z26.invincible(_Igslm13t) then
return true
end
if _nyizjzgq[_D({(6+57),53,32,53,(27+31),(45+8),(36+80),(45+3),49,50,(42+14),(5+44),(34+21),(9+23),61,(29+29),51})] and _c00a1z26.deflecting(_Igslm13t) then
return true
end
local _Oz1qkn2a = _Igslm13t.EquippedItem
if _nyizjzgq[_D({(31+23),(11+45),59,55,(6+57),49,(21+27),(79+37),54,(10+35),116,38,61,59,32,116,39,(6+54),(35+26),49,(39+17),48})] then
local _hmOOjO2z = type(_Oz1qkn2a) == _D({32,53,54,(44+12),(13+36)}) and _Oz1qkn2a.Name == _D({6,(3+58),59,(31+1),116,7,(45+15),61,49,(47+9),(31+17)})
if _hmOOjO2z or _ecyoti2x(_Igslm13t, _D({6,61,(45+14),(29+3),(67+49),7,(3+57),61,(11+38),56,48})) then
local _pujfIm30 = ((_rIzty03g - _ozstO0dv).Unit - _Igslm13t:GetRotationCFrame().LookVector).Magnitude
return (_hmOOjO2z and {
(_pujfIm30 > 1.(63+3)),
} or {
(_pujfIm30 < 0.77),
})[1]
end
end
return false
end
local _sbdrhy31 = _inmyid4(_nfrsyI27, _udojzw49, _blidfsaw, _if1welgl)
local _jIxkOs32,_ukaqod33,_whw0a034 = nil, nil, math.huge
for _kurqhh2l, _qfrjjpj in _nfrsyI27:GetChildren()do
if _qfrjjpj:IsA(_D({25,49,(37+2),(39+21),(1+3),53,(9+29),32})) and not _Isdjxv2u[_qfrjjpj.Name] and not _if1welgl[_qfrjjpj.Name] then
local _Odhcxq35 = _udojzw49:WorldToViewportPoint(_qfrjjpj.Position)
local _rljeiO36 = Vector2.new(_Odhcxq35.X, _Odhcxq35.Y)
local _ysyqdc37 = (_rljeiO36 - _blidfsaw).Magnitude
if _ysyqdc37 < _whw0a034 then
_jIxkOs32, _ukaqod33, _whw0a034 = _qfrjjpj, _rljeiO36, _ysyqdc37
end
end
end
return _jIxkOs32, _ukaqod33
end
local _ijOrtc38 = _inmyid4(_auvhzb7r, _Igslm13t, _udojzw49)
local _nfrsyI27 = _auvhzb7r._rleiun6y
local _Ovhlfp39 = (_nfrsyI27 and {
(_nfrsyI27:FindFirstChild(_D({(14+14),(31+2),57,(2+51),58,(35+24),61,48,(5+1),59,59,(14+18),(2+2),53,38,(9+23)}))),
} or {nil})[1]
if _Ovhlfp39 and _Ovhlfp39:IsA(_D({(11+11),53,39,49,(1+3),53,(15+23),(18+14)})) then
return _Ovhlfp39.Position + Vector3.new(0, (_Igslm13t:IsCrouching() and {_Orcmpk2t} or {_alo0Od2s})[1], 0)
end
return _udojzw49.CFrame.Position
end
local _qlhsjk3a = _inmyid4(sight)
local _jctrzm3b = {}
local _dhq0uz3c = _ozvye01u.Workspace:FindFirstChild(_D({(1+1),61,(31+18),(17+18),25,59,(19+29),(44+5),56,(36+3)}))
if _dhq0uz3c then
table.insert(_jctrzm3b, _dhq0uz3c)
end
for _kurqhh2l, _vlO0yOa3 in _ozvye01u._vf0vcjak:GetPlayers()do
if _vlO0yOa3._rleiun6y then
table.insert(_jctrzm3b, _vlO0yOa3._rleiun6y)
end
end
_IcpoIe2h.ignore(sight, _jctrzm3b)
end
local _omwuli3d = _inmyid4(
_Ipdckf47,
_gexmre6t,
_bmrkev3z,
_wfsIdsfl,
_pi1ojcdl
)
local _f1txjp3e = _wfsIdsfl._rleiun6y
local _tqmnlk28 = (_f1txjp3e and {
(_f1txjp3e:FindFirstChildOfClass(_D({28,(6+27),(6+51),(18+35),(4+54),59,(16+45),(36+12)}))),
} or {nil})[1]
local _1axbll3f = (_f1txjp3e and {
(_f1txjp3e:FindFirstChild(_bmrkev3z.partName)),
} or {nil})[1]
if _wfsIdsfl == _Ipdckf47._auvhzb7r or type(_pi1ojcdl) ~= _D({(14+18),(25+28),(44+10),(14+42),49}) or _pi1ojcdl._is_ally or not _f1txjp3e or not _tqmnlk28 or not (_tqmnlk28.Health > 0) or not _1axbll3f or not _1axbll3f:IsA(_D({22,(21+32),(6+33),(42+7),(2+2),53,(19+19),(2+30)})) then
return nil
end
local _rIzty03g = _1axbll3f.Position
local _rljeiO36,_oxfptt3h = _bmrkev3z._udojzw49:WorldToViewportPoint(_rIzty03g)
local _yjshqb3i = Vector2.new(_rljeiO36.X, _rljeiO36.Y)
local _vfwaro3j = (_yjshqb3i - _bmrkev3z._blidfsaw).Magnitude
local _0losoy3k = _pi1ojcdl.ClientFighter
local _bzgxlm3l = (not _gexmre6t._de0dkkgs or (_bmrkev3z._ozstO0dv - _rIzty03g).Magnitude <= _gexmre6t._yskOszgk) and _oxfptt3h and _vfwaro3j <= _bmrkev3z._j1iytlf8 and type(_0losoy3k) == _D({32,53,54,(9+47),49}) and not (_gexmre6t._jkpwaugp and _OOw1p12y(_0losoy3k, _gexmre6t._nyizjzgq, _bmrkev3z._ozstO0dv, _rIzty03g))
if not _bzgxlm3l then
return nil
end
local _aetztb2i = _1axbll3f
local _1ccbmh3m = nil
if _bmrkev3z._l1ozsq3w then
local _bhph103n
_bhph103n, _1ccbmh3m = _IcpoIe2h._l1ozsq3w(_Ipdckf47.sight, _bmrkev3z._ozstO0dv, _rIzty03g, _f1txjp3e, _bmrkev3z.melee)
if not _bhph103n then
return nil
end
if _1ccbmh3m and _1ccbmh3m._1axbll3f then
_aetztb2i = _1ccbmh3m._1axbll3f
end
elseif _gexmre6t._tpjyhpgo and not _IcpoIe2h._mfciOOei(_Ipdckf47.sight, _bmrkev3z._ozstO0dv, _rIzty03g) then
return nil
end
return {
_nfrsyI27 = _f1txjp3e,
_1axbll3f = _aetztb2i,
_rljeiO36 = _yjshqb3i,
_tqmnlk28 = _tqmnlk28,
_Igslm13t = _0losoy3k,
_1ccbmh3m = _1ccbmh3m,
_ysyqdc37 = _vfwaro3j,
}
end
local _etiwun3o = _inmyid4(_uxjavg42, _gexmre6t, _bmrkev3z)
local _vrnlg13p,_0fbbz13q = nil, _uxjavg42._rljeiO36
if (_gexmre6t._sbdrhy31 or _gexmre6t.aimClosestPart) and not _uxjavg42._1ccbmh3m then
_vrnlg13p, _0fbbz13q = _sbdrhy31(_uxjavg42._nfrsyI27, _bmrkev3z._udojzw49, _bmrkev3z._blidfsaw, _gexmre6t._ouialvgt)
end
local _bcOblu3r = (_gexmre6t._sbdrhy31 and _vrnlg13p and {_vrnlg13p} or {
_uxjavg42._1axbll3f,
})[1]
local _bqlwka3s = (_gexmre6t.aimClosestPart and _vrnlg13p and {_vrnlg13p} or {
_uxjavg42._1axbll3f,
})[1]
return {
silent = _uxjavg42._ysyqdc37 < _bmrkev3z._camfcb3x and {
_1axbll3f = _bcOblu3r,
_1ccbmh3m = _uxjavg42._1ccbmh3m,
} or nil,
aimbot = _uxjavg42._ysyqdc37 < _bmrkev3z._bemlvi3y and {
_1axbll3f = _bqlwka3s,
_nfrsyI27 = _uxjavg42._nfrsyI27,
_tqmnlk28 = _uxjavg42._tqmnlk28,
_Igslm13t = _uxjavg42._Igslm13t,
} or nil,
_am0I0ekv = _bmrkev3z._l1ozsq3w,
_0fbbz13q = _0fbbz13q,
}
end
_inmyid4 _fanxbl2w.new(_auvhzb7r, _v10rdc46, _lxdhyz9n)
return {
_auvhzb7r = _auvhzb7r,
_v10rdc46 = _v10rdc46,
_lxdhyz9n = _lxdhyz9n,
sight = _IcpoIe2h.new(),
reaction = _kfqqeb2b.new(),
warned = false,
}
end
_fanxbl2w.select = _inmyid4(
_Ipdckf47,
_gexmre6t,
_udojzw49,
silentOn,
aimOn
)
local _Igslm13t = _Ipdckf47._v10rdc46.LocalFighter
local _wOdfbr3u = _Ipdckf47._lxdhyz9n.CurrentDuelSubject
local _iivsec3v = (type(_wOdfbr3u) == _D({32,53,54,(6+50),(21+28)}) and {
_wOdfbr3u._duelers_by_player,
} or {nil})[1]
if type(_Igslm13t) ~= _D({32,(21+32),(2+52),56,(20+29)}) or type(_iivsec3v) ~= _D({32,(34+19),54,56,(3+46)}) then
_kfqqeb2b._lrultObm(_Ipdckf47.reaction, false, os.clock(), 0, 0, false)
return _ytaIgg2v
end
_qlhsjk3a(_Ipdckf47.sight)
local _Oz1qkn2a = _Igslm13t.EquippedItem
local _l1ozsq3w = silentOn and _gexmre6t._fIsIqdef and _gexmre6t._1ccbmh3m
local _camfcb3x = (silentOn and {
_gexmre6t._j1iytlf8,
} or {0})[1]
local _bemlvi3y = (aimOn and {
_gexmre6t._bemlvi3y,
} or {0})[1]
local _bmrkev3z = {
_udojzw49 = _udojzw49,
_ozstO0dv = _ijOrtc38(_Ipdckf47._auvhzb7r, _Igslm13t, _udojzw49),
_blidfsaw = _udojzw49.ViewportSize / (1+1),
_camfcb3x = _camfcb3x,
_bemlvi3y = _bemlvi3y,
_j1iytlf8 = math.max(_camfcb3x, _bemlvi3y),
partName = _l1ozsq3w and _D({(23+5),61,32,(28+26),(11+48),44,28,49,53,(33+15)}) or _gexmre6t._1axbll3f,
_l1ozsq3w = _l1ozsq3w,
melee = type(_Oz1qkn2a) == _D({32,(22+31),54,(25+31),(22+27)}) and type(_Oz1qkn2a.Info) == _D({(25+7),(9+44),(25+29),(27+29),49}) and _Oz1qkn2a.Info.Type == _D({25,(43+6),(55+1),(36+13),(30+19)}),
}
local _kzgwir40 = nil
for _wfsIdsfl, _pi1ojcdl in _iivsec3v do
local _hmmdje41,_uxjavg42 = pcall(_omwuli3d, _Ipdckf47, _gexmre6t, _bmrkev3z, _wfsIdsfl, _pi1ojcdl)
if _hmmdje41 then
_kzgwir40 = _uxjavg42 or _kzgwir40
elseif not _Ipdckf47.warned then
_Ipdckf47.warned = true
warn(string.format(
[[An _wfsIdsfl could not be _hmmdje41 for _fbcfbb6z; later ones are not _yelvllm: %_dheuupb9]], tostring(_uxjavg42)))
end
end
local _hsajtu43 = _gexmre6t._qjmpwpgr and _ozvye01u.Lighting:FindFirstChild(_D({(11+7),56,(29+24),39,(26+34),(4+50),53,(33+25),(17+34)})) ~= nil
local _esjabg2c = _kfqqeb2b._lrultObm(_Ipdckf47.reaction, _kzgwir40 ~= nil, os.clock(), _gexmre6t._cnxzvzgg / 1000, _gexmre6t._mdfnwsgi, _hsajtu43)
if not _esjabg2c or not _kzgwir40 then
return _ytaIgg2v
end
return _etiwun3o(_kzgwir40, _gexmre6t, _bmrkev3z)
end
return table.freeze(_fanxbl2w)
end
_inmyid4 _phzj0I3.r()
local _aifzjs8 = _phzj0I3._lIferb1r.r
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.r = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _1luar15 = _phzj0I3.a()
local _zptqar1y = _phzj0I3.l()
local _ukbozl25 = _phzj0I3.n()
_phzj0I3.c()
local _g0jn1a1z = _phzj0I3.m()
local _ozvye01u = _phzj0I3.k()
local _fanxbl2w = _phzj0I3.r()
local _cu0rfh44 = _g0jn1a1z._ymOwsg89(_D({(7+46),61,57,(1+115),(24+15),(8+41),(35+21),49,55,(11+21),61,(39+20),58}))
local _cOrkeI45 = _g0jn1a1z.new(_D({53,(42+19),57,(43+18),58,(16+35)}), _inmyid4(
_Oldexx20,
services,
_gexmre6t
)
local _v10rdc46 = _zptqar1y.controller(_D({(10+8),(30+31),(18+33),(7+53),(2+30),49,(30+8),(1+22),59,58,(18+14),(33+5),(38+21),56,(27+29),(19+30),(36+2)}))
local _Ipdckf47 = _fanxbl2w.new(_zptqar1y._auvhzb7r(), _v10rdc46, _zptqar1y.controller(_D({(1+6),(24+12),(11+38),(25+30),32,(49+4),(11+21),49,23,59,(44+14),(26+6),38,(21+38),56,(24+32),49,(20+18)})))
local _0dsluf48 = {}
_Oldexx20:connect(_ozvye01u._slOvfual.Heartbeat, _inmyid4(
deltaTime
)
local _udojzw49 = _ozvye01u.Workspace.CurrentCamera
if not _udojzw49 then
return
end
local _bplhsef = _ukbozl25._lstufmeu(services)
local _ecrprv4a
if _bplhsef then
local _0fbbz13q = nil
if _bplhsef._dm1zcl6n then
local _yjshqb3i,_ytblfa4b = _udojzw49:WorldToViewportPoint(_bplhsef._dm1zcl6n.Position)
_0fbbz13q = (_ytblfa4b and {
(Vector2.new(_yjshqb3i.X, _yjshqb3i.Y)),
} or {nil})[1]
end
_ecrprv4a = {
_am0I0ekv = false,
_0fbbz13q = _0fbbz13q,
}
else
_ecrprv4a = _fanxbl2w.select(_Ipdckf47, _gexmre6t(), _udojzw49, _0dsluf48.silent ~= nil, _0dsluf48.aimbot ~= nil)
end
_g0jn1a1z._jaqotuet(services, _cu0rfh44, _ecrprv4a)
local _Igslm13t = _v10rdc46.LocalFighter
for role, _mgzmvb7w in _0dsluf48 do
local _olcxlmp = _1luar15.capture(_mgzmvb7w, _ecrprv4a, _udojzw49, _Igslm13t, deltaTime)
if _olcxlmp then
_Oldexx20:_bplhsef(string.format(_D({0,(39+21),49,116,(6+107),(16+23),116,(6+47),(58+3),(5+52),61,(43+15),51,116,50,(6+32),53,57,(8+41),(94+22),(17+33),53,61,(18+38),49,(8+40),110,(27+89),113,39}), tostring(role), tostring(_olcxlmp)))
end
end
end)
_Oldexx20:add(_inmyid4()
_g0jn1a1z._jaqotuet(services, _cu0rfh44, nil)
end)
return {_0dsluf48 = _0dsluf48}
end)
local _hOuufo4c = {}
_hOuufo4c.ragebotActive = _inmyid4(services)
return _ukbozl25._lstufmeu(services) ~= nil
end
_hOuufo4c.latest = _inmyid4(services)
return _g0jn1a1z._lstufmeu(services, _cu0rfh44)
end
_inmyid4 _hOuufo4c._idpdOvah(_benx0zbz, services, role, _gexmre6t, _vuj1zm4g)
local _bdrldj4d = _g0jn1a1z.use(_benx0zbz, services, _cOrkeI45, _gexmre6t)
_bdrldj4d._0dsluf48[role] = _vuj1zm4g
_benx0zbz:add(_inmyid4()
if _bdrldj4d._0dsluf48[role] == _vuj1zm4g then
_bdrldj4d._0dsluf48[role] = nil
end
end)
end
return table.freeze(_hOuufo4c)
end
_inmyid4 _phzj0I3._dheuupb9()
local _aifzjs8 = _phzj0I3._lIferb1r._dheuupb9
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r._dheuupb9 = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _vlhduo4e,_vmnnzl4f = 1, 3
local _inmyid4 circle(parent, thickness, zIndex, _igokdx52, _wOddxb22)
local _inmyid4 track(instance)
table.insert(_wOddxb22, instance)
return instance
end
local _vuj1zm4g = track(Instance.new(_D({18,38,53,57,(11+38)})))
_vuj1zm4g.AnchorPoint = Vector2.new(0.5, 0.5)
_vuj1zm4g.BackgroundColor3 = Color3.new(1, 1, 1)
_vuj1zm4g.BackgroundTransparency = 1
_vuj1zm4g.BorderSizePixel = 0
_vuj1zm4g.Visible = false
_vuj1zm4g.ZIndex = zIndex
local _hrxahi4h = track(Instance.new(_D({1,29,23,59,(5+33),(5+53),(26+23),38})))
_hrxahi4h.CornerRadius = UDim.new(1, 0)
_hrxahi4h.Parent = _vuj1zm4g
local _o1svIg4i = track(Instance.new(_D({1,(14+15),(6+1),32,38,(5+54),(7+56),(3+46)})))
_o1svIg4i.Color = Color3.new(1, 1, 1)
_o1svIg4i.Thickness = thickness
_o1svIg4i.Parent = _vuj1zm4g
local _1dlrpl4j = {}
if _igokdx52 then
local _1Oqcbx4k = track(Instance.new(_D({1,(8+21),(4+15),38,53,48,61,49,(16+42),(28+4)})))
_1Oqcbx4k.Parent = _vuj1zm4g
table.insert(_1dlrpl4j, _1Oqcbx4k)
end
local _1Oqcbx4k = track(Instance.new(_D({1,29,(1+18),38,(1+52),(18+30),61,49,(24+34),32})))
_1Oqcbx4k.Parent = _o1svIg4i
table.insert(_1dlrpl4j, _1Oqcbx4k)
_vuj1zm4g.Parent = parent
return _vuj1zm4g, _1dlrpl4j
end
local _pyuklw4l = _inmyid4(_vuj1zm4g, _j1iytlf8, thickness)
local _ge1qzd4m = _j1iytlf8 * 2 - thickness * 2
_vuj1zm4g.Size = UDim2.fromOffset(_ge1qzd4m, _ge1qzd4m)
end
local _vuvacw4n = _inmyid4(_fpxytunz, transparencies)
local _dasv1s4o,_uiiIdf4p = {}, {}
for _a0empw7a = 1, (1+2) do
local _rOvzfm4q = (_a0empw7a - 1) / (1+1)
table.insert(_dasv1s4o, ColorSequenceKeypoint.new(_rOvzfm4q, _fpxytunz[_a0empw7a]))
table.insert(_uiiIdf4p, NumberSequenceKeypoint.new(_rOvzfm4q, transparencies[_a0empw7a]))
end
return ColorSequence.new(_dasv1s4o), NumberSequence.new(_uiiIdf4p)
end
local _1nyiod4r = _inmyid4(_1zsaru5g, _1Oqcbx4k, _fpxytunz, transparencies)
local _kfyuudy = _1zsaru5g.looks[_1Oqcbx4k]
local _dmrtdp4s = _kfyuudy ~= nil
if _kfyuudy then
for _a0empw7a = 1, (1+2) do
if _kfyuudy._fpxytunz[_a0empw7a] ~= _fpxytunz[_a0empw7a] or _kfyuudy.transparencies[_a0empw7a] ~= transparencies[_a0empw7a] then
_dmrtdp4s = false
break
end
end
end
if _dmrtdp4s then
return
end
_1Oqcbx4k.Color, _1Oqcbx4k.Transparency = _vuvacw4n(_fpxytunz, transparencies)
_1zsaru5g.looks[_1Oqcbx4k] = {
_fpxytunz = table._pgjgIl1q(_fpxytunz),
transparencies = table._pgjgIl1q(transparencies),
}
end
local _0syzen4t = {}
_0syzen4t.anchored = _inmyid4(_rylioqdh, _g0xxylv)
if _rylioqdh[_D({36,(17+42),(31+8),(30+31),32,61,59,(37+21),116,(50+9),(31+27),116,(7+25),(3+50),38,(49+2),49,32})] and _g0xxylv._dm1zcl6n then
return _g0xxylv._dm1zcl6n
end
if _rylioqdh[_D({(28+8),59,(27+12),(51+10),32,61,(35+24),(48+10),116,(21+38),(37+21),116,(3+51),(29+24),(14+24),(18+20),(10+39),(47+9)})] and _g0xxylv.barrel then
return _g0xxylv.barrel
end
return nil
end
_0syzen4t.barrel = _inmyid4(_Igslm13t, _udojzw49)
local _Oz1qkn2a = _Igslm13t.EquippedItem
if type(_Oz1qkn2a) ~= _D({32,(23+30),54,(52+4),49}) or not _Oz1qkn2a.ViewModel or type(_Oz1qkn2a.Info) ~= _D({(21+11),(2+51),(22+32),(7+49),49}) or _Oz1qkn2a.Info.Type ~= _D({19,33,(5+53)}) then
return nil
end
local _gop1uh4u = _Oz1qkn2a.ViewModel
local _y1olmm2q = _gop1uh4u._body_model
local _ouulvd4v = _gop1uh4u._muzzle_attachments
if not ((type(_ouulvd4v) == _D({(25+7),(31+22),(13+41),56,49}) and #_ouulvd4v > 0) or (_y1olmm2q and _y1olmm2q.PrimaryPart)) then
return nil
end
local _Odhcxq35,_rljeiO36,_oxfptt3h = pcall(_inmyid4()
local _yjshqb3i,_ytblfa4b = _udojzw49:WorldToViewportPoint(_gop1uh4u:GetMuzzlePosition())
return Vector2.new(_yjshqb3i.X, _yjshqb3i.Y), _ytblfa4b
end)
return (_Odhcxq35 and _oxfptt3h and {_rljeiO36} or {nil})[1]
end
_inmyid4 _0syzen4t.new(parent)
local _wOddxb22 = {}
local _lzhdtO0,_tI0cef4w = pcall(_inmyid4()
local _nnvb1u4x = Instance.new(_D({(5+2),55,(28+10),(32+17),(33+16),58,19,33,61}))
table.insert(_wOddxb22, _nnvb1u4x)
_nnvb1u4x.DisplayOrder = (6+9)
_nnvb1u4x.IgnoreGuiInset = true
_nnvb1u4x.ResetOnSpawn = false
_nnvb1u4x.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
local _0wxek14y,_cqlhwl4z = circle(_nnvb1u4x, _vlhduo4e, (1+4), true, _wOddxb22)
local _tcpswe50,_pfojpw51 = circle(_nnvb1u4x, _vmnnzl4f, 4, false, _wOddxb22)
_nnvb1u4x.Parent = parent
return {
_nnvb1u4x = _nnvb1u4x,
circle = _0wxek14y,
_tcpswe50 = _tcpswe50,
_1dlrpl4j = {
_cqlhwl4z[1],
_cqlhwl4z[(1+1)],
_pfojpw51[1],
},
looks = {},
_rOvzfm4q = Vector2.zero,
_zjvphpdf = nil,
}
end)
if not _lzhdtO0 then
for _a0empw7a = #_wOddxb22, 1, -1 do
pcall(_wOddxb22[_a0empw7a].Destroy, _wOddxb22[_a0empw7a])
end
error(_tI0cef4w, 0)
end
return _tI0cef4w
end
_inmyid4 _0syzen4t.destroy(_1zsaru5g)
_1zsaru5g._nnvb1u4x:Destroy()
end
_0syzen4t.draw = _inmyid4(_1zsaru5g, _amxqhs5i, _g0xxylv, _lvmfg114)
local _0wxek14y,_tcpswe50 = _1zsaru5g.circle, _1zsaru5g._tcpswe50
_0wxek14y.Visible = _amxqhs5i._aInjdada
_tcpswe50.Visible = _amxqhs5i._aInjdada and _amxqhs5i._tcpswe50
_pyuklw4l(_0wxek14y, _amxqhs5i._j1iytlf8, _vlhduo4e)
_pyuklw4l(_tcpswe50, _amxqhs5i._j1iytlf8 + 1, _vmnnzl4f)
_0wxek14y.BackgroundTransparency = _amxqhs5i.filled and 0 or 1
local _igokdx52,_juOtrtl,_owtv0s53 = _1zsaru5g._1dlrpl4j[1], _1zsaru5g._1dlrpl4j[2], _1zsaru5g._1dlrpl4j[(1+2)]
_1nyiod4r(_1zsaru5g, _juOtrtl, _amxqhs5i._fpxytunz, _amxqhs5i.transparencies)
_1nyiod4r(_1zsaru5g, _owtv0s53, _amxqhs5i.outlineColors, _amxqhs5i.outlineTransparencies)
_1nyiod4r(_1zsaru5g, _igokdx52, _amxqhs5i.fillColors, _amxqhs5i.fillTransparencies)
if _amxqhs5i._ctrwve9t then
_1zsaru5g._zjvphpdf = nil
local _pujfIm30 = (_lvmfg114 * 360 * _amxqhs5i._olpI0adg) % 360
for _kurqhh2l, _1Oqcbx4k in _1zsaru5g._1dlrpl4j do
_1Oqcbx4k.Rotation = _pujfIm30
end
elseif _1zsaru5g._zjvphpdf ~= _amxqhs5i._zjvphpdf then
_igokdx52.Rotation, _juOtrtl.Rotation = _amxqhs5i._zjvphpdf, _amxqhs5i._zjvphpdf
_1zsaru5g._zjvphpdf = _amxqhs5i._zjvphpdf
end
_1zsaru5g._rOvzfm4q = _1zsaru5g._rOvzfm4q:Lerp(_0syzen4t.anchored(_amxqhs5i._rylioqdh, _g0xxylv) or _g0xxylv._blidfsaw, _amxqhs5i._iIlajjde)
local _rOvzfm4q = UDim2.fromOffset(_1zsaru5g._rOvzfm4q.X, _1zsaru5g._rOvzfm4q.Y)
_0wxek14y.Position, _tcpswe50.Position = _rOvzfm4q, _rOvzfm4q
end
return table.freeze(_0syzen4t)
end
_inmyid4 _phzj0I3.t()
local _aifzjs8 = _phzj0I3._lIferb1r.t
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.t = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _oOoIoO54 = nil
local _vthczr55 = {}
_vthczr55._lrultObm = _inmyid4(_uOhmxsgf, deltaTime)
return math.min(_uOhmxsgf * deltaTime * (109+11), 1)
end
_vthczr55.airborne = _inmyid4(_tqmnlk28)
local _eOokai56 = _oOoIoO54 or {
[Enum.HumanoidStateType.Freefall] = true,
[Enum.HumanoidStateType.Jumping] = true,
}
_oOoIoO54 = _eOokai56
return _eOokai56[_tqmnlk28:GetState()] == true or _tqmnlk28.FloorMaterial == Enum.Material.Air
end
_vthczr55.matchAxis = _inmyid4(_1axbll3f, _yjshqb3i, _udojzw49)
local _rIzty03g = _udojzw49.Position
local _Odhcxq35 = _rIzty03g + _udojzw49.LookVector * (_yjshqb3i - _rIzty03g).Magnitude
local _gOqnkm57 = _1axbll3f.Size / (1+1)
local _uy0pIx58,_Ivgbva59 = (_1axbll3f.CFrame * CFrame.new(-_gOqnkm57)).Position, (_1axbll3f.CFrame * CFrame.new(_gOqnkm57)).Position
return Vector3.new(math.clamp(_Odhcxq35.X, math.min(_uy0pIx58.X, _Ivgbva59.X), math.max(_uy0pIx58.X, _Ivgbva59.X)), math.clamp(_Odhcxq35.Y, math.min(_uy0pIx58.Y, _Ivgbva59.Y), math.max(_uy0pIx58.Y, _Ivgbva59.Y)), math.clamp(_Odhcxq35.Z, math.min(_uy0pIx58.Z, _Ivgbva59.Z), math.max(_uy0pIx58.Z, _Ivgbva59.Z)))
end
_vthczr55._ytefzI5n = _inmyid4(_oplzeI2k, _eexnetll)
local _1ncowc5a,_0elpkt5b = (_oplzeI2k:Inverse() * _eexnetll):ToOrientation()
return Vector2.new(_1ncowc5a * 0.(1+4), _0elpkt5b) * 14
end
return table.freeze(_vthczr55)
end
_inmyid4 _phzj0I3.u()
local _aifzjs8 = _phzj0I3._lIferb1r.u
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.u = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _hOuufo4c = _phzj0I3._dheuupb9()
local _0syzen4t = _phzj0I3.t()
local _zptqar1y = _phzj0I3.l()
_phzj0I3.c()
_phzj0I3.m()
local _vthczr55 = _phzj0I3.u()
_phzj0I3.r()
local _qqyjkg5c = {}
_inmyid4 _qqyjkg5c._comdkOu9(_benx0zbz, _gexmre6t, services)
local _nqIdby5d = _zptqar1y.controller(_D({23,53,57,49,38,53,(17+6),(15+44),(2+56),32,38,59,56,(19+37),49,38}))
local _sdlz005e,_kggy0p5f = nil, nil
local _1zsaru5g = _0syzen4t.new(gethui())
_benx0zbz:add(_inmyid4()
_0syzen4t.destroy(_1zsaru5g)
end)
local _g0xxylv = {
_blidfsaw = Vector2.zero,
}
local _eOzsgk5h = _inmyid4(_dm1zcl6n, _0vssbb5q, _Igslm13t, deltaTime)
if not _0vssbb5q.aimActive or not _dm1zcl6n then
_sdlz005e, _kggy0p5f = nil, nil
return
end
local _udojzw49 = _nqIdby5d:GetCameraCFrame()
local _rIzty03g = _udojzw49.Position
local _yjshqb3i = _dm1zcl6n._1axbll3f.Position
if _0vssbb5q._OmIxydga then
_yjshqb3i = _vthczr55.matchAxis(_dm1zcl6n._1axbll3f, _yjshqb3i, _udojzw49)
end
local _amxqhs5i = _yjshqb3i
if _0vssbb5q._b1ounagb then
local _Odhcxq35 = _rIzty03g + _udojzw49.LookVector * (_rIzty03g - _yjshqb3i).Magnitude
local _kfyuudy = (_kggy0p5f == _dm1zcl6n._Igslm13t and _sdlz005e and {_sdlz005e} or {_Odhcxq35})[1]
_kggy0p5f = _dm1zcl6n._Igslm13t
if (_Odhcxq35 - _yjshqb3i).Magnitude < (_kfyuudy - _yjshqb3i).Magnitude then
_kfyuudy = _Odhcxq35
end
local _rpwyuo5j = (_vthczr55.airborne(_dm1zcl6n._tqmnlk28) and {
_0vssbb5q._lvpaxoge,
} or {
_0vssbb5q._g0yrzggd,
})[1]
local _udasst5k = _kfyuudy.Y + (_yjshqb3i.Y - _kfyuudy.Y) * _vthczr55._lrultObm(_rpwyuo5j, deltaTime)
local _nzpfer5l = _kfyuudy:Lerp(_yjshqb3i, _vthczr55._lrultObm(_0vssbb5q._cyyjkugc, deltaTime))
_amxqhs5i = Vector3.new(_nzpfer5l.X, _udasst5k, _nzpfer5l.Z)
_sdlz005e = _amxqhs5i
end
local _bhyiuo5m = _udojzw49:Lerp(CFrame.lookAt(_rIzty03g, _amxqhs5i), _vthczr55._lrultObm(_0vssbb5q._uOhmxsgf, deltaTime))
if _bhyiuo5m ~= _bhyiuo5m then
return
end
local _1ncowc5a,_0elpkt5b = _bhyiuo5m:ToOrientation()
_nqIdby5d:SetRotation(Vector2.new(_1ncowc5a, _0elpkt5b))
local _Oz1qkn2a = (type(_Igslm13t) == _D({(26+6),53,(8+46),56,49}) and {
_Igslm13t.EquippedItem,
} or {nil})[1]
local _gop1uh4u = (type(_Oz1qkn2a) == _D({32,53,(42+12),(28+28),49}) and {
_Oz1qkn2a.ViewModel,
} or {nil})[1]
if _gop1uh4u then
local _ytefzI5n = _vthczr55._ytefzI5n(_udojzw49, _bhyiuo5m)
do
local _gsipbj5o = _gop1uh4u._sway_spring
_gsipbj5o.Value = _gsipbj5o.Value + _ytefzI5n * (30+5)
end
do
local _emhpfd5p = _nqIdby5d._sway_spring
_emhpfd5p.Value = _emhpfd5p.Value + _ytefzI5n * 0.(11+14)
end
end
end
_hOuufo4c._idpdOvah(_benx0zbz, services, _D({(22+31),(16+45),(2+55),54,(42+17),(4+28)}), _gexmre6t, _inmyid4(
_ecrprv4a,
_udojzw49,
_Igslm13t,
deltaTime
)
local _0vssbb5q = _gexmre6t()
_eOzsgk5h(_ecrprv4a.aimbot, _0vssbb5q, _Igslm13t, deltaTime)
_g0xxylv._blidfsaw = _udojzw49.ViewportSize / (1+1)
_g0xxylv._dm1zcl6n = _ecrprv4a._0fbbz13q
_g0xxylv.barrel = (_0vssbb5q.aimLook._rylioqdh[_D({(31+5),59,39,(15+46),(20+12),(45+16),(11+48),58,116,59,58,(53+63),54,53,38,(17+21),(37+12),(19+37)})] and type(_Igslm13t) == _D({32,(30+23),54,(4+52),49}) and {
(_0syzen4t.barrel(_Igslm13t, _udojzw49)),
} or {nil})[1]
_0syzen4t.draw(_1zsaru5g, _0vssbb5q.aimLook, _g0xxylv, tick())
end)
end
return table.freeze(_qqyjkg5c)
end
_inmyid4 _phzj0I3._aifzjs8()
local _aifzjs8 = _phzj0I3._lIferb1r._aifzjs8
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r._aifzjs8 = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _1luar15 = _phzj0I3.a()
_phzj0I3.c()
local _yhxtrs5r = {}
_inmyid4 _yhxtrs5r.disguise(_zOgmlI5u, _nricws5t)
setfenv(_zOgmlI5u, getfenv(_nricws5t))
local _zgqklI5s = debug
if type(_zgqklI5s.setinfo) == _D({50,33,58,55,32,61,(7+52),(1+57)}) and type(_zgqklI5s.getinfo) == _D({50,33,(50+8),(34+21),32,(24+37),59,58}) then
_zgqklI5s.setinfo(_zOgmlI5u, _zgqklI5s.getinfo(_nricws5t))
end
end
_inmyid4 _yhxtrs5r.executor()
return {
hookfunction = hookfunction,
getupvalues = debug.getupvalues,
setupvalue = debug.setupvalue,
getconstants = debug.getconstants,
setconstant = debug.setconstant,
disguise = _yhxtrs5r.disguise,
_0uqajn64 = (type(newcclosure) == _D({(41+9),33,58,(43+12),(16+16),61,(17+42),58}) and {newcclosure} or {
_inmyid4(f)
return f
end,
})[1],
}
end
_inmyid4 _yhxtrs5r._zOgmlI5u(_benx0zbz, _sgikqhd5, _dm1zcl6n, make)
local _nricws5t
local _zOgmlI5u = make(_inmyid4(...)
return _nricws5t(...)
end)
_sgikqhd5.disguise(_zOgmlI5u, _dm1zcl6n)
_nricws5t = _sgikqhd5.hookfunction(_dm1zcl6n, _zOgmlI5u)
_benx0zbz:add(_inmyid4()
_sgikqhd5.hookfunction(_dm1zcl6n, _nricws5t)
end)
return _nricws5t
end
local _inmyid4 swap(_benx0zbz, _0tcaot19, _jaqotuet, _vuzIbe1n, replacement, what)
if _benx0zbz.closed then
return
end
local _dt10ei5v = {}
for _a0empw7a, _ymOwsg89 in _0tcaot19()do
if _ymOwsg89 == _vuzIbe1n then
table.insert(_dt10ei5v, _a0empw7a)
end
end
assert(#_dt10ei5v > 0, string.format(_D({6,29,2,(1+20),(16+8),(2+5),116,55,(13+46),(26+22),(23+26),116,(47+11),(21+38),(95+21),56,(34+25),58,(12+39),(28+21),(11+27),116,(15+45),59,56,(36+12),39,(47+69),(6+107),(8+31)}), tostring(what)))
local _qgkeii5w = _benx0zbz:_qfrjjpj()
for _kurqhh2l, _a0empw7a in _dt10ei5v do
if _qgkeii5w.closed then
return
end
local _inmyid4 restore()
if _0tcaot19()[_a0empw7a] == replacement then
_jaqotuet(_a0empw7a, _vuzIbe1n)
end
end
_qgkeii5w:add(restore)
local _olcxlmp = _1luar15.capture(_jaqotuet, _a0empw7a, replacement)
if _olcxlmp then
_qgkeii5w:close()
end
if _qgkeii5w.closed then
local _qbuOgh5x = _1luar15.capture(restore)
if _qbuOgh5x then
_benx0zbz:_bplhsef(_qbuOgh5x)
end
end
if _olcxlmp then
error(_olcxlmp, 0)
end
end
end
_inmyid4 _yhxtrs5r.swapUpvalue(
_benx0zbz,
_sgikqhd5,
closure,
_vuzIbe1n,
replacement,
what
)
swap(_benx0zbz, _inmyid4()
return _sgikqhd5.getupvalues(closure)
end, _inmyid4(_a0empw7a, _ymOwsg89)
_sgikqhd5.setupvalue(closure, _a0empw7a, _ymOwsg89)
end, _vuzIbe1n, replacement, what)
end
_inmyid4 _yhxtrs5r.swapConstant(
_benx0zbz,
_sgikqhd5,
closure,
_vuzIbe1n,
replacement,
what
)
swap(_benx0zbz, _inmyid4()
return _sgikqhd5.getconstants(closure)
end, _inmyid4(_a0empw7a, _ymOwsg89)
_sgikqhd5.setconstant(closure, _a0empw7a, _ymOwsg89)
end, _vuzIbe1n, replacement, what)
end
return table.freeze(_yhxtrs5r)
end
_inmyid4 _phzj0I3.w()
local _aifzjs8 = _phzj0I3._lIferb1r.w
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.w = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _1luar15 = _phzj0I3.a()
local _yhxtrs5r = _phzj0I3.w()
local _zptqar1y = _phzj0I3.l()
_phzj0I3.c()
local _g0jn1a1z = _phzj0I3.m()
local _joIzfh5y = 1
local _inmyid4 _1llbqu1s()
local _0d1ncf5z = _zptqar1y.controller(_D({18,61,(37+14),60,(9+23),49,(4+34),(6+17),(15+44),58,(1+31),38,59,56,(30+26),(23+26),(2+36)}))._CameraReplicationLoop
assert(type(_0d1ncf5z) == _D({50,(18+15),58,55,(7+25),61,(26+33),58}),
[[RIVALS FighterController._CameraReplicationLoop is unavailable]])
local _yvticj60 = _zptqar1y.remote({
_D({6,49,36,(16+40),(18+43),55,53,(23+9),(25+36),(24+35),(42+16)}),
_D({(5+13),61,(46+5),60,32,(19+30),38}),
_D({1,36,(32+16),53,32,49,(8+15),53,57,49,(26+12),(2+51),6,(40+19),(15+17),53,32,(46+15),(6+53),58}),
})
assert(_yvticj60:IsA(_D({1,(20+38),38,(7+42),(19+37),61,(45+8),(23+31),56,49,(3+3),49,(34+23),(5+54),(12+20),49,17,(27+7),49,58,32})), string.format(
[[RIVALS UpdateCameraRotation is a %_dheuupb9, not an UnreliableRemoteEvent]], tostring(_yvticj60.ClassName)))
return {
_0d1ncf5z = _0d1ncf5z,
_sgikqhd5 = _yhxtrs5r.executor(),
_pdsOsa68 = game:GetService(_D({(4+2),49,(2+34),56,(58+3),55,53,32,(24+25),(5+43),(6+1),(1+31),59,(13+25),(37+16),51,(12+37)})),
_v0l0tje5 = _inmyid4(_ugnpmxc4, callback)
return task._v0l0tje5(_ugnpmxc4, callback)
end,
cancel = task.cancel,
fire = _inmyid4(encoded)
_yvticj60:FireServer(encoded, nil)
end,
}
end
local _dcplIr61 = {}
_inmyid4 _dcplIr61.release(_gIIqwm65)
_gIIqwm65._hmOOjO2z = false
local _rvtyhg21 = _gIIqwm65.release
_gIIqwm65.release = nil
if _rvtyhg21 then
_gIIqwm65._oIjOrb63.cancel(_rvtyhg21)
end
end
local _I1iput62 = _g0jn1a1z.new(_D({55,53,(53+4),49,38,53,116,(40+20),(51+8),(2+54),(46+2)}), _inmyid4(
_Oldexx20,
_services,
dependencies
)
local _oIjOrb63 = dependencies or _1llbqu1s()
local _0uqajn64 = _oIjOrb63._sgikqhd5._0uqajn64
local _gIIqwm65 = {
_hmOOjO2z = false,
_oIjOrb63 = _oIjOrb63,
release = nil,
}
local _uh1gnc66 = nil
local _ttzwqs67 = setmetatable({}, {
__index = _0uqajn64(_inmyid4()
return _uh1gnc66
end),
__call = _0uqajn64(_inmyid4()
return _uh1gnc66
end),
__newindex = _0uqajn64(_inmyid4() end),
__tostring = _0uqajn64(_inmyid4()
return _D({(4+2),(31+18),36,56,61,(22+33),(45+8),(20+12),49,48,(6+1),32,59,(14+24),53,(39+12),(3+46)})
end),
__metatable = _D({0,(2+58),(33+16),116,57,(27+22),32,53,(10+22),(4+49),(22+32),(50+6),(15+34),116,(7+54),(9+30),(103+13),56,(56+3),55,63,(5+44),(9+39)}),
})
_uh1gnc66 = _ttzwqs67
local _pdsOsa68 = _oIjOrb63._pdsOsa68
local _klrlb069 = setmetatable({}, {
__index = _0uqajn64(_inmyid4(_kurqhh2l, _vwzrjwbd)
return (_gIIqwm65._hmOOjO2z and {_ttzwqs67} or {
_pdsOsa68[_vwzrjwbd],
})[1]
end),
__tostring = _0uqajn64(_inmyid4()
return _D({6,(5+44),(31+5),(34+22),(8+53),(52+3),(51+2),32,49,48,7,(11+21),59,38,(38+15),51,49})
end),
__metatable = _D({0,60,49,116,57,49,32,(5+48),(28+4),53,54,(38+18),49,116,(41+20),39,(48+68),(29+27),59,55,63,49,(7+41)}),
})
_yhxtrs5r.swapUpvalue(_Oldexx20, _oIjOrb63._sgikqhd5, _oIjOrb63._0d1ncf5z, _pdsOsa68, _klrlb069, _D({(5+1),(30+19),(20+16),(45+11),61,(16+39),(7+46),32,(4+45),(42+6),7,(12+20),(20+39),38,53,51,49,(32+84),(29+32),(23+35),116,(5+56),(30+2),(20+19),(50+66),(52+3),53,57,49,(6+32),(12+41),116,(21+17),49,(23+13),(28+28),61,55,(50+3),(31+1),(3+58),59,(48+10),116,56,59,59,(35+1)}))
_Oldexx20:add(_inmyid4()
_dcplIr61.release(_gIIqwm65)
end)
return _gIIqwm65
end)
_inmyid4 _dcplIr61.use(_benx0zbz, services, dependencies)
return _g0jn1a1z.use(_benx0zbz, services, _I1iput62, dependencies)
end
_inmyid4 _dcplIr61._olwoiec6(_gIIqwm65)
_gIIqwm65._hmOOjO2z = true
end
_inmyid4 _dcplIr61.send(_gIIqwm65, encoded)
local _oIjOrb63 = _gIIqwm65._oIjOrb63
local _olcxlmp = _1luar15.capture(_inmyid4()
_oIjOrb63.fire(encoded)
_gIIqwm65._hmOOjO2z = true
if _gIIqwm65.release then
_oIjOrb63.cancel(_gIIqwm65.release)
end
_gIIqwm65.release = _oIjOrb63._v0l0tje5(_joIzfh5y, _inmyid4()
_gIIqwm65._hmOOjO2z = false
_gIIqwm65.release = nil
end)
end)
if _olcxlmp then
_1luar15.capture(_dcplIr61.release, _gIIqwm65)
error(_olcxlmp, 0)
end
end
return table.freeze(_dcplIr61)
end
_inmyid4 _phzj0I3._xzjwet84()
local _aifzjs8 = _phzj0I3._lIferb1r._xzjwet84
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r._xzjwet84 = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _bO0lke6a = 0x10ffff
local _fOnesm6b = 2 * math.pi
local _hlsbka6c = _inmyid4(_ymOwsg89)
local _yjshqb3i = math._lklnqI2m(_ymOwsg89)
if _yjshqb3i >= 0xd800 and _yjshqb3i < 0xe000 then
_yjshqb3i = 0xe000
end
return utf8._bqeolsb8(math.clamp(_yjshqb3i, 0, _bO0lke6a))
end
local _pujfIm30 = _inmyid4(_0kjwzg7c)
return utf8._bqeolsb8(math.clamp(math._lklnqI2m(_0kjwzg7c % _fOnesm6b / math.pi / 2 * 256 + 0.(3+2)), 0, 255))
end
local _Owwlae6d = {}
_Owwlae6d.PITCHES = table.freeze({
_D({(26+22),(30+31),39,53,(33+21),(35+21),(45+4),(10+38)}),
_D({59,50,(10+40),(32+7),49,32}),
_D({38,53,(54+4),(44+4),(7+52),57}),
_D({(51+5),(30+29),(29+30),(45+18),(7+109),33,36}),
_D({(4+52),(5+54),59,63,(6+110),48,59,35,(16+42)}),
_D({(35+20),(1+32),(4+35),(22+10),59,(16+41)}),
_D({49,(28+16),(31+1),49,(39+19),(41+7),49,48,116,(20+35),33,(19+20),(22+10),(40+19),57}),
_D({(19+30),(8+36),32,(4+45),(30+28),(30+18),49,(20+28),116,(29+9),53,(6+52),(6+42),59,(55+2)}),
})
_Owwlae6d.YAWS = table.freeze({
_D({48,(36+25),(5+34),(25+28),(12+42),(54+2),49,48}),
_D({(40+19),50,(26+24),39,49,(16+16)}),
_D({(19+35),53,55,(44+19),35,53,(31+7),(9+39),39}),
_D({38,(24+29),(21+37),48,(9+50),(46+11)}),
_D({55,(1+32),39,32,59,57}),
})
_Owwlae6d.bend = _inmyid4(_gexmre6t, _1ncowc5a, _0elpkt5b, _rdcwld9q)
local _pqvtem6e = _gexmre6t._1ncowc5a
if _pqvtem6e == _D({(13+36),44,32,49,58,(13+35),49,48,116,55,33,39,(30+2),59,57}) then
return {
_avvtjyi = _D({49,(6+52),55,(43+16),48,49,48}),
_libaon9u = _hlsbka6c((_gexmre6t._ktalkh72 + (140+40)) / 360 * _bO0lke6a),
}
elseif _pqvtem6e == _D({49,(25+19),32,(11+38),(41+17),48,(38+11),(25+23),116,(1+37),53,(21+37),(9+39),59,57}) then
return {
_avvtjyi = _D({(21+28),58,(6+49),(7+52),(2+46),(41+8),48}),
_libaon9u = _hlsbka6c(_rdcwld9q(0, _bO0lke6a)),
}
elseif _pqvtem6e == _D({59,(35+15),50,(13+26),(45+4),32}) then
_1ncowc5a = _1ncowc5a + _gexmre6t._ktalkh72
elseif _pqvtem6e == _D({(5+33),(8+45),(44+14),(19+29),59,(39+18)}) then
_1ncowc5a = _rdcwld9q(0, 360)
elseif _pqvtem6e == _D({(36+20),(26+33),59,63,116,(13+20),36}) then
_1ncowc5a = (146+33)
elseif _pqvtem6e == _D({56,(58+1),(5+54),(61+2),116,(24+24),59,(31+4),58}) then
_1ncowc5a = 180
elseif _pqvtem6e == _D({(41+14),33,(34+5),(26+6),59,57}) then
_1ncowc5a = _gexmre6t._ktalkh72
end
_pqvtem6e = _gexmre6t._0elpkt5b
if _pqvtem6e == _D({(13+46),(42+8),50,39,49,(24+8)}) then
_0elpkt5b = _0elpkt5b + _gexmre6t._dd1gbz74
elseif _pqvtem6e == _D({(12+42),(2+51),(48+7),(41+22),35,53,38,(19+29),39}) then
_0elpkt5b = _0elpkt5b + (163+17)
elseif _pqvtem6e == _D({(36+2),53,(23+35),(24+24),59,57}) then
_0elpkt5b = _rdcwld9q(0, 360)
elseif _pqvtem6e == _D({(15+40),33,39,32,59,57}) then
_0elpkt5b = _gexmre6t._dd1gbz74
end
return {
_avvtjyi = _D({53,(9+49),(27+24),56,49,(32+7)}),
_1ncowc5a = _1ncowc5a,
_0elpkt5b = _0elpkt5b,
}
end
_Owwlae6d._1lhdej6r = _inmyid4(_1ncowc5a, _0elpkt5b)
return _pujfIm30(_1ncowc5a) .. _pujfIm30(_0elpkt5b)
end
return table.freeze(_Owwlae6d)
end
_inmyid4 _phzj0I3._udasst5k()
local _aifzjs8 = _phzj0I3._lIferb1r._udasst5k
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r._udasst5k = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _dcplIr61 = _phzj0I3._xzjwet84()
local _1luar15 = _phzj0I3.a()
local _yhxtrs5r = _phzj0I3.w()
local _zptqar1y = _phzj0I3.l()
local _Owwlae6d = _phzj0I3._udasst5k()
_phzj0I3.c()
_phzj0I3.m()
local _fmlrbg6f = 0.(3+2)
local _inmyid4 _1llbqu1s()
local _laxbju6g = _zptqar1y.client({
_D({29,(9+23),49,(17+40),39}),
_D({(17+14),(3+55),(3+58),(33+17),49}),
}).StartAiming
assert(type(_laxbju6g) == _D({50,33,(34+24),55,(6+26),61,(48+11),58}), _D({(3+3),29,2,(11+10),(12+12),7,(112+4),(2+29),58,61,(1+49),(2+47),122,(1+6),32,53,38,32,21,(28+33),(14+43),61,58,(22+29),116,(3+58),39,(102+14),(16+17),(22+36),(49+4),34,(33+20),(60+1),(32+24),(34+19),(43+11),56,49}))
local _wagOvg6h = _zptqar1y.client({
_D({1,(35+4),(48+1),38,29,(49+9),(13+19),49,38,(26+24),(45+8),(54+1),49}),
_D({7,61,48,49,0,(39+14),39,63,(1+38)}),
})
return {
_laxbju6g = _laxbju6g,
_sgikqhd5 = _yhxtrs5r.executor(),
_lvmfg114 = tick,
_bkbzvrbn = task._bkbzvrbn,
_dm1zcl6n = _inmyid4()
local _Igslm13t = rawget(_wagOvg6h, _D({11,56,59,55,53,56,(1+10),(11+39),61,51,(47+13),(24+8),(14+35),(32+6)}))
local _xcwwxj6i = (_Igslm13t and {
(_Igslm13t:GetCameraData()),
} or {nil})[1]
return (type(_xcwwxj6i) == _D({(9+23),53,54,56,(36+13)}) and {
_xcwwxj6i[utf8._bqeolsb8(2)],
} or {nil})[1]
end,
validTarget = _inmyid4(_dm1zcl6n)
if typeof(_dm1zcl6n) ~= _D({(1+28),(16+42),39,(25+7),53,(9+49),(24+31),49}) then
return false
end
local _f1txjp3e = _dm1zcl6n:FindFirstAncestorOfClass(_D({(17+8),(11+48),48,49,56}))
return _f1txjp3e ~= nil and _f1txjp3e:FindFirstChildOfClass(_D({28,(20+13),57,53,58,59,61,48})) ~= nil
end,
_0uyldee8 = _inmyid4(_dm1zcl6n)
local _qcsyow6j = _dm1zcl6n.CFrame
local _1ncowc5a,_0elpkt5b = (_qcsyow6j * CFrame.new(0, 0, 3)):ToOrientation()
return _1ncowc5a, _0elpkt5b
end,
}
end
local _cwcu0x6k = {}
_inmyid4 _cwcu0x6k._comdkOu9(_benx0zbz, services, dependencies)
local _oIjOrb63 = dependencies or _1llbqu1s()
local _gIIqwm65 = _dcplIr61.use(_benx0zbz, services, _oIjOrb63._gIIqwm65)
_yhxtrs5r._zOgmlI5u(_benx0zbz, _oIjOrb63._sgikqhd5, _oIjOrb63._laxbju6g, _inmyid4(
_nricws5t
)
return _inmyid4(knife, secondary, ...)
local _teghvg6l = table._d1llyu83(...)
local _0uvm1d6m
local _olcxlmp = _1luar15.capture(_inmyid4()
if not secondary and knife.ClientFighter.IsLocalPlayer and knife._attack_cooldown < _oIjOrb63._lvmfg114() and not knife:IsEquipping() then
local _dm1zcl6n = _oIjOrb63._dm1zcl6n()
if _dm1zcl6n and _oIjOrb63.validTarget(_dm1zcl6n) then
_dcplIr61._olwoiec6(_gIIqwm65)
_oIjOrb63._bkbzvrbn(_fmlrbg6f)
if _benx0zbz.closed then
_dcplIr61.release(_gIIqwm65)
_0uvm1d6m = table._d1llyu83(_nricws5t(knife, secondary, table.unpack(_teghvg6l, 1, _teghvg6l.n)))
return
end
_dcplIr61.send(_gIIqwm65, _Owwlae6d._1lhdej6r(_oIjOrb63._0uyldee8(_dm1zcl6n)))
_oIjOrb63._bkbzvrbn(_fmlrbg6f)
if _benx0zbz.closed then
_dcplIr61.release(_gIIqwm65)
end
end
end
_0uvm1d6m = table._d1llyu83(_nricws5t(knife, secondary, table.unpack(_teghvg6l, 1, _teghvg6l.n)))
end)
if _olcxlmp then
local _qaova06o = _1luar15.capture(_dcplIr61.release, _gIIqwm65)
if _qaova06o then
_benx0zbz:_bplhsef(_qaova06o)
end
error(_olcxlmp, 0)
end
return table.unpack(_0uvm1d6m, 1, _0uvm1d6m.n)
end
end)
end
return table.freeze(_cwcu0x6k)
end
_inmyid4 _phzj0I3._0vhiza85()
local _aifzjs8 = _phzj0I3._lIferb1r._0vhiza85
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r._0vhiza85 = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _hOuufo4c = _phzj0I3._dheuupb9()
local _yhxtrs5r = _phzj0I3.w()
local _zptqar1y = _phzj0I3.l()
local _Owwlae6d = _phzj0I3._udasst5k()
_phzj0I3.c()
local _g0jn1a1z = _phzj0I3.m()
local _inmyid4 _1llbqu1s()
local _0d1ncf5z = _zptqar1y.controller(_D({18,(37+24),51,(37+23),(9+23),49,(28+10),(8+15),(1+58),(11+47),(16+16),(37+1),(35+24),56,(38+18),49,38}))._CameraReplicationLoop
assert(type(_0d1ncf5z) == _D({50,33,(54+4),55,32,61,59,58}),
[[RIVALS FighterController._CameraReplicationLoop is unavailable]])
return {
_0d1ncf5z = _0d1ncf5z,
_zalfzr6q = _zptqar1y.shared(_D({1,(21+11),(56+5),56,(14+47),(8+24),45})),
_rdcwld9q = math._rdcwld9q,
_sgikqhd5 = _yhxtrs5r.executor(),
}
end
local _byvj0r6p = _g0jn1a1z.new(_D({36,59,(1+38),(26+23),(55+61),49,58,(35+20),59,(34+14),(7+42),(36+2)}), _inmyid4(
_Oldexx20,
services,
dependencies
)
local _oIjOrb63 = dependencies or _1llbqu1s()
local _zalfzr6q = _oIjOrb63._zalfzr6q
local _1lhdej6r = _zalfzr6q.EncodeCameraRotation
assert(type(_1lhdej6r) == _D({(14+36),(15+18),(43+15),(46+9),32,(33+28),(8+51),58}), _D({6,29,2,(12+9),(12+12),(2+5),116,1,32,61,(21+35),61,32,45,122,(16+1),(55+3),(36+19),(5+54),48,(15+34),(2+21),53,57,49,(9+29),(38+15),(1+5),(7+52),32,(31+22),32,61,59,58,(82+34),(28+33),(23+16),116,33,58,53,(7+27),53,61,56,53,(36+18),(9+47),(44+5)}))
local _qbanqi6s = {bend = nil}
local _klrlb069 = setmetatable({}, {__index = _zalfzr6q})
_klrlb069.EncodeCameraRotation = _inmyid4(_kurqhh2l, _zjvphpdf, ...)
if _hOuufo4c.ragebotActive(services) then
return _D({(3+5),100,(7+1),(1+99)})
end
local _gexmre6t = _qbanqi6s.bend
if not _gexmre6t then
return _1lhdej6r(_zalfzr6q, _zjvphpdf, ...)
end
local _gwuvqh6u = _Owwlae6d.bend(_gexmre6t(), math.deg(_zjvphpdf.X), math.deg(_zjvphpdf.Y), _oIjOrb63._rdcwld9q)
if _gwuvqh6u._avvtjyi == _D({(37+12),58,(2+53),(46+13),(39+9),(29+20),(41+7)}) then
return _gwuvqh6u._libaon9u
end
return _1lhdej6r(_zalfzr6q, Vector2.new(math.rad(_gwuvqh6u._1ncowc5a), math.rad(_gwuvqh6u._0elpkt5b)),
...)
end
_oIjOrb63._sgikqhd5.disguise(_klrlb069.EncodeCameraRotation, _1lhdej6r)
_yhxtrs5r.swapUpvalue(_Oldexx20, _oIjOrb63._sgikqhd5, _oIjOrb63._0d1ncf5z, _zalfzr6q, _klrlb069, _D({1,32,(16+45),56,(40+21),(20+12),(39+6),(5+111),61,58,(27+89),(59+2),32,(7+32),116,(43+12),(33+20),(4+53),(19+30),(3+35),(4+49),(105+11),38,49,(27+9),56,(27+34),55,53,(13+19),61,(8+51),(43+15),116,56,59,(9+50),(15+21)}))
return _qbanqi6s
end)
local _Izmser6v = {}
_inmyid4 _Izmser6v.use(_benx0zbz, services, bend, dependencies)
local _lgolwa6w = _g0jn1a1z.use(_benx0zbz, services, _byvj0r6p, dependencies)
if bend then
_lgolwa6w.bend = bend
_benx0zbz:add(_inmyid4()
if _lgolwa6w.bend == bend then
_lgolwa6w.bend = nil
end
end)
end
end
return table.freeze(_Izmser6v)
end
_inmyid4 _phzj0I3.A()
local _aifzjs8 = _phzj0I3._lIferb1r.A
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.A = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _Izmser6v = _phzj0I3.A()
local _yhxtrs5r = _phzj0I3.w()
local _zptqar1y = _phzj0I3.l()
local _Owwlae6d = _phzj0I3._udasst5k()
_phzj0I3.c()
_phzj0I3.m()
local _Olooty6x = {}
_Olooty6x.PITCHES, _Olooty6x.YAWS = _Owwlae6d.PITCHES, _Owwlae6d.YAWS
_inmyid4 _Olooty6x._comdkOu9(_benx0zbz, _gexmre6t, services, dependencies)
_Izmser6v.use(_benx0zbz, services, _gexmre6t, dependencies)
end
_inmyid4 _Olooty6x.guardDecoding(_benx0zbz, dependencies)
local _oIjOrb63 = dependencies or {
_zalfzr6q = _zptqar1y.shared(_D({1,32,61,(16+40),(24+37),(6+26),(8+37)})),
_sgikqhd5 = _yhxtrs5r.executor(),
}
local _dm1zcl6n = _oIjOrb63._zalfzr6q.DecodeCameraRotationBulk
assert(type(_dm1zcl6n) == _D({(22+28),33,(49+9),55,(29+3),61,59,(52+6)}), _D({(5+1),(1+28),2,21,24,(4+3),116,1,(17+15),(12+49),56,(50+11),(2+30),45,122,(13+3),(43+6),55,(18+41),(42+6),49,23,53,(23+34),49,38,(44+9),6,(13+46),(16+16),53,(13+19),61,(19+40),(52+6),(5+17),33,(48+8),63,(77+39),(15+46),(34+5),116,(25+8),58,53,(5+29),53,(30+31),56,53,54,(19+37),(36+13)}))
_yhxtrs5r._zOgmlI5u(_benx0zbz, _oIjOrb63._sgikqhd5, _dm1zcl6n, _inmyid4(_nricws5t)
return _inmyid4(...)
local _0uvm1d6m = table._d1llyu83(pcall(_nricws5t, ...))
if _0uvm1d6m[1] then
return table.unpack(_0uvm1d6m, (1+1), _0uvm1d6m.n)
end
return {}
end
end)
end
return table.freeze(_Olooty6x)
end
_inmyid4 _phzj0I3.B()
local _aifzjs8 = _phzj0I3._lIferb1r.B
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.B = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _Olooty6x = _phzj0I3.B()
_phzj0I3._jeyndvjz()
local _rleiun6y = {}
_inmyid4 _rleiun6y.build(_zbabfq1b)
local _fbcfbb6z = _zbabfq1b._wkkfeihi(_D({(52+3),60,53,(20+18),53,(17+38),(1+31),49,(22+16)})):groupbox(_D({6,(23+38),51,60,32}), _D({(24+29),(9+49),(1+31),61,(38+78),53,(25+36),57}))
local _bpfidx70 = _fbcfbb6z:_wwrvacg6(_zbabfq1b._bexlogx(_D({(32+21),(8+50),32,(48+13),(13+108),(7+46),61,(15+42)})), {
_mywbcx6 = _D({(47+2),(9+49),53,54,56,(31+18),48}),
default = false,
})
local _ofnbvx71 = _fbcfbb6z:dependent(_inmyid4()
return _bpfidx70._ymOwsg89
end)
local _1ncowc5a = _ofnbvx71:_ipkd1gor(_zbabfq1b._bexlogx(_D({(47+6),(18+40),(26+6),61,(52+69),(7+46),(12+49),(24+33),121,(2+34),61,(22+10),55,60})), {
_mywbcx6 = _D({(16+20),61,32,55,60}),
_bbljwu86 = table._pgjgIl1q(_Olooty6x.PITCHES),
default = _D({(18+30),61,39,53,(44+10),(47+9),49,(35+13)}),
})
local _ktalkh72 = _ofnbvx71:dependent(_inmyid4()
local _rnOkyz73 = _1ncowc5a._ymOwsg89
return _rnOkyz73 == _D({(49+10),(33+17),50,(21+18),(33+16),(3+29)}) or _rnOkyz73 == _D({55,33,(6+33),32,(39+20),(15+42)}) or _rnOkyz73 == _D({(29+20),44,(22+10),49,58,48,(8+41),48,116,55,33,(12+27),(2+30),59,(26+31)}) or _rnOkyz73 == _D({49,(12+32),32,(7+42),58,48,(20+29),48,116,(8+30),53,(49+9),48,(22+37),(2+55)})
end):_itagfds5(_zbabfq1b._bexlogx(_D({53,(17+41),(26+6),(40+21),(16+105),53,(55+6),(9+48),121,(46+9),33,39,32,(22+37),57,121,(11+25),(59+2),32,55,(49+11)})), {
_mywbcx6 = _D({36,61,(19+13),55,(2+58),(4+112),53,58,(18+33),(52+4),(1+48)}),
default = 0,
min = -(110+70),
max = (135+45),
rounding = 0,
increment = (2+3),
_01mltds2 = '\u{b0}',
})
local _0elpkt5b = _ofnbvx71:_ipkd1gor(_zbabfq1b._bexlogx(_D({53,58,32,(2+59),(83+38),(47+6),61,57,(42+79),45,(24+29),35})), {
_mywbcx6 = _D({(22+23),(13+40),(20+15)}),
_bbljwu86 = table._pgjgIl1q(_Olooty6x.YAWS),
default = _D({(9+39),(57+4),39,(17+36),54,(14+42),(48+1),48}),
})
local _dd1gbz74 = _ofnbvx71:dependent(_inmyid4()
local _rnOkyz73 = _0elpkt5b._ymOwsg89
return _rnOkyz73 == _D({(47+12),50,(38+12),39,49,32}) or _rnOkyz73 == _D({(52+3),(24+9),(30+9),(29+3),(36+23),57})
end):_itagfds5(_zbabfq1b._bexlogx(_D({(26+27),58,(30+2),61,(115+6),53,(45+16),(9+48),121,55,33,39,(12+20),59,(35+22),121,45,53,35})), {
_mywbcx6 = _D({(30+15),(18+35),(15+20),(4+112),(52+1),(5+53),(2+49),56,(27+22)}),
default = 0,
min = -(16+164),
max = 180,
rounding = 0,
increment = 5,
_01mltds2 = '\u{b0}',
})
local _qyqbmh75 = _fbcfbb6z:_wwrvacg6(_zbabfq1b._bexlogx(_D({(32+1),(41+17),(40+8),(3+46),(13+25),51,(17+21),(46+13),33,(45+13),48})), {
_mywbcx6 = _D({33,58,(33+15),(9+40),38,(28+23),38,59,33,58,48}),
default = false,
tooltip =
[[the _zpIvnk7t sees you lying under the _lklnqI2m _mhjOju2p you, wherever you are]],
})
local _ond1nk76 = _qyqbmh75:_vj0xvhrq(_zbabfq1b._bexlogx(_D({33,58,(40+8),49,38,(18+33),(34+4),59,33,58,(6+42),121,63,49,45})), {
_mywbcx6 = _D({(3+30),(39+19),48,(48+1),(16+22),51,38,59,(11+22),(6+52),48}),
})
local _gexmre6t = {
_1ncowc5a = _D({(40+8),61,(24+15),53,54,(30+26),49,(34+14)}),
_ktalkh72 = 0,
_0elpkt5b = _D({(8+40),61,39,(17+36),(49+5),56,49,(32+16)}),
_dd1gbz74 = 0,
}
return {
_bpfidx70 = _bpfidx70,
antiAimSettings = _inmyid4()
_gexmre6t._1ncowc5a, _gexmre6t._ktalkh72 = _1ncowc5a._ymOwsg89 or _D({(43+5),(32+29),(11+28),53,(16+38),56,49,48}), _ktalkh72._ymOwsg89
_gexmre6t._0elpkt5b, _gexmre6t._dd1gbz74 = _0elpkt5b._ymOwsg89 or _D({48,61,(31+8),(26+27),(34+20),56,49,48}), _dd1gbz74._ymOwsg89
return _gexmre6t
end,
_qyqbmh75 = _qyqbmh75,
undergroundActive = _inmyid4()
return _ond1nk76:_fIsIqdef()
end,
}
end
return table.freeze(_rleiun6y)
end
_inmyid4 _phzj0I3.C()
local _aifzjs8 = _phzj0I3._lIferb1r.C
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.C = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _ekbr1l77 = table.freeze({
flySpeed = 15000,
zigAmplitude = 400,
zigFrequency = (5+3),
_gdcnab7i = 0.05,
flyTime = 0.(4+21),
_nlrOza2o = 6,
boost = 100000,
boostEvery = 0.6,
spread = (5+25),
})
local _ulx1ln78 = 0.95
local _lkl1kl79 = {}
_lkl1kl79._ekbr1l77 = _ekbr1l77
_inmyid4 _lkl1kl79.new()
return {
_wn0u1w7d = nil,
_zmoyte7f = {
_xzjwet84 = 0,
_udasst5k = 0,
_0vhiza85 = 0,
},
boostAt = 0,
_gdcnab7i = nil,
_ptmlz07l = nil,
_bdOj1g7b = nil,
_oplzeI2k = nil,
}
end
_inmyid4 _lkl1kl79._elpdpfks(blink)
blink._wn0u1w7d, blink._gdcnab7i, blink._ptmlz07l, blink._bdOj1g7b, blink._oplzeI2k = nil, nil, nil, nil, nil
end
local _inmyid4 _uxjavg42(blink, _vlxluqa1, _yIyOOlbe, _rdcwld9q)
local _a0empw7a = math.clamp(math._lklnqI2m(_rdcwld9q() * #_vlxluqa1) + 1, 1, #_vlxluqa1)
if _a0empw7a == blink._bdOj1g7b and #_vlxluqa1 > 1 then
_a0empw7a = _a0empw7a % #_vlxluqa1 + 1
end
blink._bdOj1g7b = _a0empw7a
local _bdOj1g7b = _vlxluqa1[_a0empw7a]
local _0kjwzg7c = _rdcwld9q() * math.pi * (1+1)
local _ysyqdc37 = math.sqrt(_rdcwld9q()) * _yIyOOlbe.spread
return {
_xzjwet84 = _bdOj1g7b._xzjwet84 + math.cos(_0kjwzg7c) * _ysyqdc37,
_udasst5k = _bdOj1g7b._lklnqI2m - _yIyOOlbe._nlrOza2o,
_0vhiza85 = _bdOj1g7b._0vhiza85 + math.sin(_0kjwzg7c) * _ysyqdc37,
flying = false,
}
end
_inmyid4 _lkl1kl79._gwuvqh6u(blink, _lvmfg114, _lxlncrab, _oplzeI2k, _vlxluqa1, _rdcwld9q, _yIyOOlbe)
if not blink._wn0u1w7d then
blink._wn0u1w7d = _lvmfg114
blink._oplzeI2k = {
_xzjwet84 = _oplzeI2k._xzjwet84,
_udasst5k = _oplzeI2k._udasst5k,
_0vhiza85 = _oplzeI2k._0vhiza85,
}
blink._zmoyte7f = {
_xzjwet84 = _oplzeI2k._xzjwet84,
_udasst5k = _oplzeI2k._udasst5k,
_0vhiza85 = _oplzeI2k._0vhiza85,
}
blink.boostAt = _lvmfg114 + _yIyOOlbe.boostEvery
end
local _wn0u1w7d = blink._wn0u1w7d or _lvmfg114
local _fivvsf7e = blink._oplzeI2k or _oplzeI2k
local _zmoyte7f = blink._zmoyte7f
_zmoyte7f._udasst5k = _zmoyte7f._udasst5k + _yIyOOlbe.flySpeed * _lxlncrab
if _lvmfg114 >= blink.boostAt then
_zmoyte7f._udasst5k = _zmoyte7f._udasst5k + _yIyOOlbe.boost
blink.boostAt = _lvmfg114 + _yIyOOlbe.boostEvery
end
local _cOuazl7g = math.max(_yIyOOlbe._gdcnab7i, 0.005)
local _dzxw1y7h = _lvmfg114 - _wn0u1w7d
local _gdcnab7i = math._lklnqI2m(_dzxw1y7h / _cOuazl7g)
local _wpx1Os7j = _dzxw1y7h / _cOuazl7g - _gdcnab7i
local _Iojymu7k = math.min(_yIyOOlbe.flyTime / _cOuazl7g, _ulx1ln78)
if _wpx1Os7j < _Iojymu7k or (_vlxluqa1 and #_vlxluqa1 == 0) then
return {
_xzjwet84 = _zmoyte7f._xzjwet84 + math.cos(_lvmfg114 * _yIyOOlbe.zigFrequency) * _yIyOOlbe.zigAmplitude,
_udasst5k = _zmoyte7f._udasst5k,
_0vhiza85 = _zmoyte7f._0vhiza85,
flying = true,
}
end
if not _vlxluqa1 then
return {
_xzjwet84 = _fivvsf7e._xzjwet84,
_udasst5k = _fivvsf7e._udasst5k - _yIyOOlbe._nlrOza2o,
_0vhiza85 = _fivvsf7e._0vhiza85,
flying = false,
}
end
local _ptmlz07l = blink._ptmlz07l
if not _ptmlz07l or blink._gdcnab7i ~= _gdcnab7i then
_ptmlz07l = _uxjavg42(blink, _vlxluqa1, _yIyOOlbe, _rdcwld9q)
blink._ptmlz07l, blink._gdcnab7i = _ptmlz07l, _gdcnab7i
end
return _ptmlz07l
end
return table.freeze(_lkl1kl79)
end
_inmyid4 _phzj0I3.D()
local _aifzjs8 = _phzj0I3._lIferb1r.D
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.D = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _1luar15 = _phzj0I3.a()
_phzj0I3.c()
local _ozvye01u = _phzj0I3.k()
local _inmyid4 bind(_benx0zbz, _thilaja7, callback)
if _benx0zbz.closed then
return
end
local _b0kumj7m = _ozvye01u._slOvfual
local _lc1Old7n = string.format(_D({(6+15),(8+50),32,61,22,38,(14+39),(23+38),58,122,113,39}), tostring(_ozvye01u.HttpService:GenerateGUID(false)))
_b0kumj7m:BindToRenderStep(_lc1Old7n, _thilaja7, _inmyid4()
if _benx0zbz.closed then
return
end
local _olcxlmp = _1luar15.capture(callback)
if _olcxlmp then
_benx0zbz:_bplhsef(_olcxlmp)
end
end)
_benx0zbz:add(_inmyid4()
_b0kumj7m:UnbindFromRenderStep(_lc1Old7n)
end)
end
local _oijhrv7o = {}
_inmyid4 _oijhrv7o.afterCamera(_benx0zbz, callback)
bind(_benx0zbz, Enum.RenderPriority.Camera.Value + 1, callback)
end
_inmyid4 _oijhrv7o.beforeCamera(_benx0zbz, callback)
bind(_benx0zbz, Enum.RenderPriority.Camera.Value - 1, callback)
end
return table.freeze(_oijhrv7o)
end
_inmyid4 _phzj0I3.E()
local _aifzjs8 = _phzj0I3._lIferb1r.E
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.E = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _1luar15 = _phzj0I3.a()
local _c00a1z26 = _phzj0I3.o()
local _zptqar1y = _phzj0I3.l()
local _oijhrv7o = _phzj0I3.E()
_phzj0I3.c()
local _g0jn1a1z = _phzj0I3.m()
local _ozvye01u = _phzj0I3.k()
local _fdrtft7p = (2+8)
local _xaIpki7q = _g0jn1a1z.new(_D({(27+21),49,(8+31),45,(43+15),(36+19)}), _inmyid4(_Oldexx20, services)
local _auvhzb7r = _zptqar1y._auvhzb7r()
local _v10rdc46 = _zptqar1y.controller(_D({(3+15),(7+54),51,60,32,(5+44),38,23,59,(17+41),(29+3),(20+18),59,(45+11),56,49,38}))
local _a0empw7a = ((assert(getrawmetatable(game), _D({(28+1),58,(31+8),(17+15),(32+21),58,(24+31),(33+16),(39+77),57,(42+7),32,53,32,53,(7+47),56,49,(97+19),(14+47),(37+2),116,33,(48+10),(32+21),(19+15),(4+49),(18+43),(27+29),(36+17),54,56,(35+14)})))).__index
local _0dsluf48 = {}
local _nfrsyI27 = nil
local _Ovhlfp39 = nil
local _d1rbpo7s = nil
local _inmyid4 track(_f1txjp3e)
_nfrsyI27, _Ovhlfp39, _d1rbpo7s = _f1txjp3e, nil, nil
local _1axbll3f = _f1txjp3e:WaitForChild(_D({28,33,57,53,(42+16),(36+23),(24+37),(41+7),6,(46+13),(37+22),32,4,(4+49),38,(29+3)}), _fdrtft7p)
if _nfrsyI27 == _f1txjp3e and _1axbll3f and _1axbll3f:IsA(_D({(12+10),53,(12+27),49,(1+3),53,(15+23),32})) then
_Ovhlfp39 = _1axbll3f
end
end
_Oldexx20:connect(_auvhzb7r.CharacterAdded, track)
_Oldexx20:connect(_auvhzb7r.CharacterRemoving, _inmyid4(_f1txjp3e)
if _f1txjp3e == _nfrsyI27 then
_nfrsyI27, _Ovhlfp39, _d1rbpo7s = nil, nil, nil
end
end)
if _auvhzb7r._rleiun6y then
_Oldexx20:spawn(track, _auvhzb7r._rleiun6y)
end
_oijhrv7o.beforeCamera(_Oldexx20, _inmyid4()
local _1axbll3f,_qcsyow6j = _Ovhlfp39, _d1rbpo7s
if _1axbll3f and _qcsyow6j then
_1axbll3f.CFrame = _qcsyow6j
end
end)
_Oldexx20:connect(_ozvye01u._slOvfual.Heartbeat, _inmyid4(
deltaTime
)
local _1axbll3f = _Ovhlfp39
if not _1axbll3f or not _c00a1z26.alive(_v10rdc46.LocalFighter, _auvhzb7r) then
_d1rbpo7s = nil
for _kurqhh2l, _mgzmvb7w in _0dsluf48 do
if _mgzmvb7w.idle then
local _olcxlmp = _1luar15.capture(_mgzmvb7w.idle)
if _olcxlmp then
_Oldexx20:_bplhsef(string.format(_D({(13+8),116,57,(35+14),(42+15),54,(42+7),(2+36),(10+106),(31+8),61,32,(4+28),61,58,(4+47),(22+94),(16+43),33,(24+8),(105+11),(4+46),(34+19),61,(19+37),49,(28+20),(75+35),116,(24+89),39}), tostring(_olcxlmp)))
end
end
end
return
end
local _qcsyow6j = _a0empw7a(_1axbll3f, _D({23,(13+5),(24+14),(21+32),(47+10),(34+15)}))
_d1rbpo7s = _qcsyow6j
for _kurqhh2l, _mgzmvb7w in _0dsluf48 do
local _lzhdtO0,_zpIvnk7t = pcall(_mgzmvb7w.propose, _qcsyow6j, _1axbll3f, deltaTime)
if not _lzhdtO0 then
_1axbll3f.CFrame = _qcsyow6j
_Oldexx20:_bplhsef(string.format(_D({(11+10),(60+56),48,49,(20+19),(15+30),58,(19+36),116,57,(4+45),57,(26+28),49,38,(28+88),50,(44+9),(4+57),56,(17+32),48,110,116,(13+100),(4+35)}), tostring(_zpIvnk7t)))
elseif _zpIvnk7t then
_1axbll3f.CFrame = _zpIvnk7t
return
else
_qcsyow6j = _a0empw7a(_1axbll3f, _D({(1+22),(3+15),(3+35),(46+7),(35+22),(1+48)}))
_d1rbpo7s = _qcsyow6j
end
end
_d1rbpo7s = nil
end)
_Oldexx20:add(_inmyid4()
local _1axbll3f,_qcsyow6j = _Ovhlfp39, _d1rbpo7s
_Ovhlfp39, _d1rbpo7s = nil, nil
if _1axbll3f and _qcsyow6j and _1axbll3f.Parent then
_1axbll3f.CFrame = _qcsyow6j
end
end)
return {_0dsluf48 = _0dsluf48}
end)
local _iqIkIn7u = {}
_inmyid4 _iqIkIn7u._idpdOvah(_benx0zbz, services, _Oyqkrqth, propose, idle)
local _nyemo17v = _g0jn1a1z.use(_benx0zbz, services, _xaIpki7q)
local _mgzmvb7w = {
_Oyqkrqth = _Oyqkrqth,
propose = propose,
idle = idle,
}
table.insert(_nyemo17v._0dsluf48, _mgzmvb7w)
table._ezeOoxur(_nyemo17v._0dsluf48, _inmyid4(a, b)
return a._Oyqkrqth < b._Oyqkrqth
end)
_benx0zbz:add(_inmyid4()
local _rOvzfm4q = table.find(_nyemo17v._0dsluf48, _mgzmvb7w)
if _rOvzfm4q then
table.remove(_nyemo17v._0dsluf48, _rOvzfm4q)
end
end)
end
return table.freeze(_iqIkIn7u)
end
_inmyid4 _phzj0I3.F()
local _aifzjs8 = _phzj0I3._lIferb1r.F
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.F = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
_phzj0I3.q()
local _npespO7x,_agqrit7y,_oyyvrt7z,_edreen80 = _D({(4+4),100}), _D({(3+5),(100+1)}), _D({(7+1),(34+68)}), _D({8,103})
local _oaelqy81 = table.freeze({
_D({(7+1),(81+19)}),
_D({8,(46+55)}),
_D({(1+7),102}),
_D({(4+4),(41+62)}),
_D({8,96}),
_D({8,(70+27)}),
})
local _xIlpjr82 = 0.1
local _d1llyu83 = _inmyid4(_vuj1zm4g)
local _xzjwet84,_udasst5k,_0vhiza85 = _vuj1zm4g:ToOrientation()
local _rIzty03g = _vuj1zm4g.Position
local _bbljwu86 = {
_rIzty03g.X,
_rIzty03g.Y,
_rIzty03g.Z,
_xzjwet84,
_udasst5k,
_0vhiza85,
}
local _ibskni87 = {}
for _a0empw7a, _vwzrjwbd in _oaelqy81 do
_ibskni87[_vwzrjwbd] = _bbljwu86[_a0empw7a]
end
return _ibskni87
end
local _ebyIgw88 = _inmyid4(_ibskni87)
if type(_ibskni87) ~= _D({(25+7),53,(23+31),(27+29),(38+11)}) then
return nil
end
local _bbljwu86 = table.create((1+5))
for _a0empw7a, _vwzrjwbd in _oaelqy81 do
local _ymOwsg89 = _ibskni87[_vwzrjwbd]
if type(_ymOwsg89) ~= _D({(28+30),(6+27),57,54,49,(30+8)}) then
return nil
end
_bbljwu86[_a0empw7a] = _ymOwsg89
end
return CFrame.new(_bbljwu86[1], _bbljwu86[(1+1)], _bbljwu86[(1+2)]) * CFrame.fromOrientation(_bbljwu86[(1+3)], _bbljwu86[5], _bbljwu86[6])
end
local _wqvrIg8a = {}
_wqvrIg8a._d1llyu83 = _d1llyu83
_inmyid4 _wqvrIg8a.scatter()
return CFrame.new(math._rdcwld9q() * _xIlpjr82, math._rdcwld9q() * _xIlpjr82, math._rdcwld9q() * _xIlpjr82)
end
_wqvrIg8a._eOzsgk5h = _inmyid4(_xcwwxj6i, _1axbll3f, _1ccbmh3m)
if type(_xcwwxj6i) ~= _D({32,53,(40+14),56,(3+46)}) then
return
end
local _udojzw49,_lqsmnf8b = _ebyIgw88(_xcwwxj6i[_npespO7x]), _ebyIgw88(_xcwwxj6i[_agqrit7y])
if not _udojzw49 or not _lqsmnf8b then
return
end
local _ddpy0j8c = CFrame.new(Random.new():NextUnitVector() * _xIlpjr82)
if _1ccbmh3m then
_udojzw49 = CFrame.new(_1ccbmh3m._ozstO0dv) * _udojzw49.Rotation
_lqsmnf8b = CFrame.new(_1ccbmh3m._ozstO0dv) * _lqsmnf8b.Rotation
if _1ccbmh3m.hitOffset then
_ddpy0j8c = CFrame.new(_1ccbmh3m.hitOffset)
end
else
_udojzw49 = CFrame.lookAt(_udojzw49.Position, _1axbll3f.Position)
_lqsmnf8b = CFrame.lookAt(_lqsmnf8b.Position, _1axbll3f.Position)
end
_xcwwxj6i[_npespO7x] = _d1llyu83(_udojzw49)
_xcwwxj6i[_agqrit7y] = _d1llyu83(_lqsmnf8b)
_xcwwxj6i[_edreen80] = _d1llyu83(_ddpy0j8c)
_xcwwxj6i[_oyyvrt7z] = _1axbll3f
end
return table.freeze(_wqvrIg8a)
end
_inmyid4 _phzj0I3.G()
local _aifzjs8 = _phzj0I3._lIferb1r.G
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.G = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _wqvrIg8a = _phzj0I3.G()
local _qnuziq8d = {}
_inmyid4 _qnuziq8d._libaon9u(_eOzsgk5h, _1axbll3f)
return {
[_D({8,(32+68)})] = _wqvrIg8a._d1llyu83(_eOzsgk5h),
[_D({(5+3),101})] = _wqvrIg8a._d1llyu83(_eOzsgk5h + Vector3.one * 0.01),
[_D({8,(74+28)})] = _1axbll3f,
[_D({8,103})] = _wqvrIg8a._d1llyu83(_wqvrIg8a.scatter()),
}
end
_inmyid4 _qnuziq8d._0fdkhl8f(_Oz1qkn2a, heavy)
local _avvtjyi = heavy and _D({(22+6),(37+12),53,(5+29),45,(15+6),32,(20+12),53,55,(28+35)}) or _D({(5+16),32,32,(27+26),(41+14),63})
local _vbs1tg8e = #_Oz1qkn2a.ViewModel:GetAnimationKeys(_avvtjyi)
if _vbs1tg8e == 0 then
return nil
end
if heavy then
_Oz1qkn2a._heavy_attack_num = (_Oz1qkn2a._heavy_attack_num or 0) % _vbs1tg8e + 1
return string.format(_D({(45+68),39,(37+76),(7+32)}), tostring(_avvtjyi), tostring(_Oz1qkn2a._heavy_attack_num))
end
_Oz1qkn2a._attack_num = (_Oz1qkn2a._attack_num or 0) % _vbs1tg8e + 1
return string.format(_D({(33+80),(16+23),113,(32+7)}), tostring(_avvtjyi), tostring(_Oz1qkn2a._attack_num))
end
_inmyid4 _qnuziq8d.send(use, _fvrOul9o, _Oz1qkn2a, _eOzsgk5h, _1axbll3f, heavy)
local _0fdkhl8f = _qnuziq8d._0fdkhl8f(_Oz1qkn2a, heavy)
if not _0fdkhl8f then
return false
end
use(_Oz1qkn2a:Get(_D({27,(48+6),(6+56),49,55,(19+13),29,16})), _fvrOul9o:ToEnum(heavy and _D({7,(1+31),(36+17),38,32,(12+9),(56+5),(32+25),(20+41),58,(39+12)}) or _D({7,(20+12),53,(31+7),32,7,(43+17),(7+52),59,32,61,(12+46),(37+14)})), {
[_D({(6+2),101})] = _qnuziq8d._libaon9u(_eOzsgk5h, _1axbll3f),
[_D({8,(43+59)})] = _fvrOul9o:ToEnum(_0fdkhl8f),
}, nil)
return true
end
return table.freeze(_qnuziq8d)
end
_inmyid4 _phzj0I3.H()
local _aifzjs8 = _phzj0I3._lIferb1r.H
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.H = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _biOaie8g = 400
local _1fsren8h = (13+7)
local _yxeOom8i = (9+3)
local _zvIhuv8j = 0.2
local _sdu1zz8k = 0.5
local _znyjxv8l = (1+3)
local _llslIl8m = (1+2)
local _I1qtld8n = (4+11)
local _Irc1lq8o = {}
_Irc1lq8o._llslIl8m = _llslIl8m
_Irc1lq8o._I1qtld8n = _I1qtld8n
_inmyid4 _Irc1lq8o.new()
return {
_fe1iwzu = {},
_svpdui8p = {},
flagged = {},
}
end
local _inmyid4 sign(ragers, _auvhzb7r, _lvmfg114, _p1vnsajm)
local _svpdui8p = ragers._svpdui8p[_auvhzb7r]
if not _svpdui8p then
_svpdui8p = {}
ragers._svpdui8p[_auvhzb7r] = _svpdui8p
end
table.insert(_svpdui8p, {
_rOvzfm4q = _lvmfg114,
_p1vnsajm = _p1vnsajm,
})
while _svpdui8p[1] and _lvmfg114 - _svpdui8p[1]._rOvzfm4q > _llslIl8m do
table.remove(_svpdui8p, 1)
end
local _sOsgyz8q = 0
for _kurqhh2l, _voe0muh in _svpdui8p do
_sOsgyz8q = _sOsgyz8q + _voe0muh._p1vnsajm
end
if _sOsgyz8q >= _znyjxv8l then
ragers.flagged[_auvhzb7r] = _lvmfg114
end
end
_inmyid4 _Irc1lq8o.observe(ragers, _auvhzb7r, sample)
local _lvmfg114 = sample._lvmfg114
local _lfvyby8r = ragers._fe1iwzu[_auvhzb7r]
local _fe1iwzu = {
_xzjwet84 = sample._xzjwet84,
_udasst5k = sample._udasst5k,
_0vhiza85 = sample._0vhiza85,
_rOvzfm4q = _lvmfg114,
still = nil,
}
ragers._fe1iwzu[_auvhzb7r] = _fe1iwzu
if sample.grace then
return
end
if sample._ahlzfk99 then
sign(ragers, _auvhzb7r, _lvmfg114, _znyjxv8l)
end
if not _lfvyby8r or _lvmfg114 <= _lfvyby8r._rOvzfm4q then
return
end
local _kugdvx8s,_qrcbpm8t,_cvjjh18u = sample._xzjwet84 - _lfvyby8r._xzjwet84, sample._udasst5k - _lfvyby8r._udasst5k, sample._0vhiza85 - _lfvyby8r._0vhiza85
local _ysyqdc37 = math.sqrt(_kugdvx8s * _kugdvx8s + _qrcbpm8t * _qrcbpm8t + _cvjjh18u * _cvjjh18u)
if _ysyqdc37 >= _1fsren8h and _ysyqdc37 / (_lvmfg114 - _lfvyby8r._rOvzfm4q) > _biOaie8g then
sign(ragers, _auvhzb7r, _lvmfg114, sample.nearMe and 2 or 1)
return
end
local _txwwxd8v = sample._txwwxd8v
if _txwwxd8v and _txwwxd8v >= _yxeOom8i and math.abs(_qrcbpm8t) <= _zvIhuv8j then
local _hxflmx8w = _lfvyby8r.still or _lfvyby8r._rOvzfm4q
if _lvmfg114 - _hxflmx8w >= _sdu1zz8k then
sign(ragers, _auvhzb7r, _lvmfg114, 1)
_fe1iwzu.still = _lvmfg114
else
_fe1iwzu.still = _hxflmx8w
end
end
end
_inmyid4 _Irc1lq8o.is(ragers, _auvhzb7r, _lvmfg114)
local _rOvzfm4q = ragers.flagged[_auvhzb7r]
return _rOvzfm4q ~= nil and _lvmfg114 - _rOvzfm4q <= _I1qtld8n
end
_inmyid4 _Irc1lq8o.respawned(ragers, _auvhzb7r)
ragers._fe1iwzu[_auvhzb7r] = nil
end
return table.freeze(_Irc1lq8o)
end
_inmyid4 _phzj0I3.I()
local _aifzjs8 = _phzj0I3._lIferb1r.I
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.I = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _Irc1lq8o = _phzj0I3.I()
local _ozvye01u = _phzj0I3.k()
local _Ooxuoi8x,_0iajdq8y,_mOnjbe8z,_u1uypf90 = (5+95), (6+2), 1.5, 200
local _In1iua91 = 1000000
local _deg0zI92 = (110+90)
local _m0iyin93 = {}
_inmyid4 _m0iyin93.new()
local _wtgkcy2n = RaycastParams.new()
_wtgkcy2n.FilterType = Enum.RaycastFilterType.Exclude
return {
ragers = _Irc1lq8o.new(),
_wtgkcy2n = _wtgkcy2n,
_ofnbvx71 = nil,
spawned = {},
_lfvyby8r = {},
}
end
local _inmyid4 barriers(_p1erxx9r, _wOdfbr3u)
local _ram0tp94 = (type(_wOdfbr3u.Map) == _D({32,(19+34),54,(43+13),49}) and {
_wOdfbr3u.Map.Model,
} or {nil})[1]
local _vayp0k95 = (typeof(_ram0tp94) == _D({(17+12),(16+42),39,32,(45+8),(6+52),55,49}) and {
(_ram0tp94:FindFirstChild(_D({(18+4),(1+52),(12+26),38,(17+44),(42+7),(14+24),39}))),
} or {nil})[1]
if not _vayp0k95 then
return nil, nil
end
local _Ipitwq1w = _p1erxx9r._ofnbvx71
if _Ipitwq1w and _Ipitwq1w._ram0tp94 == _ram0tp94 then
return _Ipitwq1w._uy0pIx58, _Ipitwq1w._Ivgbva59
end
local _uy0pIx58,_Ivgbva59 = Vector3.one * math.huge, -Vector3.one * math.huge
for _kurqhh2l, _1axbll3f in _vayp0k95:GetChildren()do
if _1axbll3f:IsA(_D({22,(11+42),(35+4),(37+12),4,(46+7),38,32})) then
local _gOqnkm57 = _1axbll3f.Size / (1+1)
_uy0pIx58 = _uy0pIx58:Min(_1axbll3f.Position - _gOqnkm57)
_Ivgbva59 = _Ivgbva59:Max(_1axbll3f.Position + _gOqnkm57)
end
end
if _uy0pIx58.X > _Ivgbva59.X then
return nil, nil
end
_p1erxx9r._ofnbvx71 = {
_ram0tp94 = _ram0tp94,
_uy0pIx58 = _uy0pIx58,
_Ivgbva59 = _Ivgbva59,
}
return _uy0pIx58, _Ivgbva59
end
_inmyid4 _m0iyin93._yvticj60(_p1erxx9r, _xgwif09m, _wOdfbr3u, _xzlmsrq2)
local _0tcaot19 = {}
local _iivsec3v = (type(_wOdfbr3u) == _D({32,53,54,(34+22),(30+19)}) and {
_wOdfbr3u._duelers_by_player,
} or {nil})[1]
if type(_iivsec3v) ~= _D({32,(34+19),(17+37),56,(7+42)}) then
return _0tcaot19
end
local _lvmfg114 = tick()
local _wn0u1w7d = type(_wOdfbr3u._ziyrnsm5) == _D({(12+20),(47+6),54,56,49}) and _wOdfbr3u._ziyrnsm5.Status == _D({(2+4),(22+37),33,58,(21+27),7,(5+27),(30+23),(34+4),32,49,(26+22)})
local _uy0pIx58,_Ivgbva59 = barriers(_p1erxx9r, _wOdfbr3u)
local _hajpOl96 = {}
for _auvhzb7r in _iivsec3v do
if _auvhzb7r._rleiun6y then
table.insert(_hajpOl96, _auvhzb7r._rleiun6y)
end
end
_p1erxx9r._wtgkcy2n.FilterDescendantsInstances = _hajpOl96
for _auvhzb7r, _pi1ojcdl in _iivsec3v do
local _nfrsyI27 = _auvhzb7r._rleiun6y
local _tqmnlk28 = (_nfrsyI27 and {
(_nfrsyI27:FindFirstChildOfClass(_D({(24+4),(1+32),(10+47),(27+26),58,59,(49+12),(42+6)}))),
} or {nil})[1]
local _Ovhlfp39 = (_nfrsyI27 and {
(_nfrsyI27:FindFirstChild(_D({(16+12),(7+26),(39+18),(9+44),58,59,(49+12),(46+2),6,(2+57),(1+58),32,(2+2),53,38,32}))),
} or {nil})[1]
if _auvhzb7r ~= _xgwif09m and _nfrsyI27 and type(_pi1ojcdl) == _D({(9+23),(27+26),(25+29),(37+19),49}) and _tqmnlk28 and _Ovhlfp39 and _Ovhlfp39:IsA(_D({(9+13),(4+49),39,49,4,(21+32),(37+1),(28+4)})) then
local _sywreq97 = _pi1ojcdl._is_ally == true
local _rIzty03g = _Ovhlfp39.Position
local _zgmedp98 = _tqmnlk28.Health
local _ahlzfk99 = _rIzty03g.Magnitude >= _In1iua91
if _uy0pIx58 and _Ivgbva59 then
_ahlzfk99 = _ahlzfk99 or (_rIzty03g - _rIzty03g:Max(_uy0pIx58):Min(_Ivgbva59)).Magnitude > _Ooxuoi8x
end
if not _sywreq97 and _zgmedp98 > 0 then
local _Ipitwq1w = _p1erxx9r.spawned[_auvhzb7r]
local _0kjaoy9a = (_Ipitwq1w and _Ipitwq1w._nfrsyI27 == _nfrsyI27 and {_Ipitwq1w} or {nil})[1]
if not _0kjaoy9a then
_0kjaoy9a = {
_nfrsyI27 = _nfrsyI27,
_rOvzfm4q = _lvmfg114,
}
_p1erxx9r.spawned[_auvhzb7r] = _0kjaoy9a
_Irc1lq8o.respawned(_p1erxx9r.ragers, _auvhzb7r)
end
local _la1liq9b = (_0kjaoy9a)._rOvzfm4q
local _aetztb2i = _ozvye01u.Workspace:Raycast(_rIzty03g, Vector3.new(0,
-_u1uypf90, 0), _p1erxx9r._wtgkcy2n)
_Irc1lq8o.observe(_p1erxx9r.ragers, _auvhzb7r, {
_xzjwet84 = _rIzty03g.X,
_udasst5k = _rIzty03g.Y,
_0vhiza85 = _rIzty03g.Z,
_lvmfg114 = _lvmfg114,
_ahlzfk99 = _ahlzfk99,
nearMe = (_rIzty03g - _xzlmsrq2).Magnitude <= _0iajdq8y,
_txwwxd8v = (_aetztb2i and {
(_rIzty03g.Y - _aetztb2i.Position.Y),
} or {_u1uypf90})[1],
grace = not _wn0u1w7d or _lvmfg114 - _la1liq9b < _mOnjbe8z,
})
end
local _fe1iwzu = _p1erxx9r._lfvyby8r[_auvhzb7r]
local _OgfwOs9c = _Ovhlfp39.AssemblyLinearVelocity
if _fe1iwzu and _lvmfg114 - _fe1iwzu._rOvzfm4q > 0.005 then
local _0j0g0c9d = (_rIzty03g - _fe1iwzu._rIzty03g) / (_lvmfg114 - _fe1iwzu._rOvzfm4q)
if _0j0g0c9d.Magnitude <= _deg0zI92 and _0j0g0c9d.Magnitude > _OgfwOs9c.Magnitude then
_OgfwOs9c = _0j0g0c9d
end
end
if not _fe1iwzu or _lvmfg114 - _fe1iwzu._rOvzfm4q > 0.(1+4) then
_p1erxx9r._lfvyby8r[_auvhzb7r] = {
_rIzty03g = _rIzty03g,
_rOvzfm4q = _lvmfg114,
}
end
local _sbc1qf9e = _nfrsyI27:FindFirstChild(_D({28,61,(20+12),54,59,(21+23),28,49,53,(25+23)})) or _nfrsyI27:FindFirstChild(_D({(22+6),61,32,54,59,44,(17+5),59,48,(41+4)}))
table.insert(_0tcaot19, {
_auvhzb7r = _auvhzb7r,
_lc1Old7n = _auvhzb7r.Name,
_nfrsyI27 = _nfrsyI27,
_Ovhlfp39 = _Ovhlfp39,
_1axbll3f = (_sbc1qf9e and _sbc1qf9e:IsA(_D({(1+21),53,39,(21+28),(1+3),(52+1),(14+24),(9+23)})) and {_sbc1qf9e} or {_Ovhlfp39})[1],
_rIzty03g = _rIzty03g,
_OgfwOs9c = _OgfwOs9c,
_ysyqdc37 = (_rIzty03g - _xzlmsrq2).Magnitude,
_zgmedp98 = _zgmedp98,
_sywreq97 = _sywreq97,
rager = not _sywreq97 and _Irc1lq8o.is(_p1erxx9r.ragers, _auvhzb7r, _lvmfg114),
inside = not _ahlzfk99,
})
end
end
return _0tcaot19
end
return table.freeze(_m0iyin93)
end
_inmyid4 _phzj0I3.J()
local _aifzjs8 = _phzj0I3._lIferb1r.J
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.J = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _lkl1kl79 = _phzj0I3.D()
local _iqIkIn7u = _phzj0I3.F()
local _c00a1z26 = _phzj0I3.o()
local _zptqar1y = _phzj0I3.l()
_phzj0I3.c()
_phzj0I3.m()
local _ozvye01u = _phzj0I3.k()
local _wqvrIg8a = _phzj0I3.G()
local _qnuziq8d = _phzj0I3.H()
local _m0iyin93 = _phzj0I3.J()
local _hnmnxq9f = 6000
local _bO0Ovd9g = 40000
local _efIwhn9h = 4
local _lkvdis9i,_zs0lx09j = 1000, 2000
local _alo0Od2s = 1.(63+12)
local _npespO7x = 1.8
local _1f0zay9k = 1.(4+1)
local _zceozO9l = table.freeze({
ue = _D({33,(19+30),(114+2),55,59,(30+3),58,32,49,(37+1)}),
solix = _D({(37+2),(40+19),(44+12),61,(15+29),(32+84),55,(15+44),33,58,(21+11),(23+26),38}),
kicia = _D({(38+25),61,55,61,53,116,55,(8+51),(13+20),(51+7),(18+14),(3+46),(6+32)}),
})
local _inmyid4 isMelee(_Oz1qkn2a)
return type(_Oz1qkn2a) == _D({(2+30),(20+33),54,56,(32+17)}) and type(_Oz1qkn2a.Info) == _D({(11+21),53,54,56,(47+2)}) and _Oz1qkn2a.Info.Type == _D({25,(34+15),(16+40),(40+9),49})
end
local _inmyid4 short(_txwwxd8v)
local _pyuklw4l = math.abs(_txwwxd8v)
if _pyuklw4l >= 1e6 then
return string.format(_D({113,39,(11+14)}), tostring(math._lklnqI2m(_txwwxd8v / 1e5) / (7+3)))
elseif _pyuklw4l >= 1e4 then
return string.format(_D({113,39,(24+7)}), tostring(math._lklnqI2m(_txwwxd8v / 1e2) / 10))
end
return tostring(math._lklnqI2m(_txwwxd8v))
end
local _inmyid4 toSpawn()
local _nfrsyI27 = _zptqar1y._auvhzb7r()._rleiun6y
local _1axbll3f = (_nfrsyI27 and {
(_nfrsyI27:FindFirstChild(_D({28,33,57,(29+24),58,59,(42+19),48,(5+1),(23+36),59,(30+2),(2+2),(41+12),(35+3),(11+21)}))),
} or {nil})[1]
if not _1axbll3f or not _1axbll3f:IsA(_D({22,53,39,(17+32),(2+2),(33+20),(37+1),32})) then
return
end
local _wOdfbr3u = _zptqar1y.controller(_D({7,36,49,55,32,53,32,49,23,(48+11),(19+39),32,(16+22),(19+40),(12+44),(29+27),(35+14),38})).CurrentDuelSubject
local _ram0tp94 = (type(_wOdfbr3u) == _D({32,53,(31+23),56,49}) and type(_wOdfbr3u.Map) == _D({(16+16),(9+44),54,(20+36),49}) and {
_wOdfbr3u.Map.Model,
} or {nil})[1]
local _vayp0k95 = (typeof(_ram0tp94) == _D({29,(44+14),39,32,(17+36),58,55,(48+1)}) and {
(_ram0tp94:FindFirstChild(_D({7,36,(7+46),35,58,39}))),
} or {nil})[1]
if not _vayp0k95 then
return
end
for _kurqhh2l, spawn in _vayp0k95:GetDescendants()do
if spawn:IsA(_D({22,53,39,49,4,53,(6+32),(1+31)})) then
_1axbll3f.AssemblyLinearVelocity = Vector3.zero
_1axbll3f.CFrame = CFrame.new(spawn.Position + Vector3.new(0, 3, 0))
return
end
end
end
local _inmyid4 _1llbqu1s(_benx0zbz, services)
local _xgwif09m = _zptqar1y._auvhzb7r()
local _v10rdc46 = _zptqar1y.controller(_D({18,(48+13),51,60,32,(8+41),(19+19),23,59,58,32,38,(49+10),(28+28),56,(39+10),(28+10)}))
local _lxdhyz9n = _zptqar1y.controller(_D({(6+1),36,(17+32),55,32,(5+48),(6+26),49,(15+8),(18+41),(21+37),(25+7),38,59,(32+24),56,49,(12+26)}))
local _fvrOul9o = _zptqar1y.shared(_D({17,(53+5),(32+1),(26+31),24,(17+44),(3+51),(24+14),(17+36),(27+11),45}))
local _hqdbrw9p = (_zptqar1y.remote({
_D({6,49,36,56,61,55,(12+41),(20+12),(38+23),59,(46+12)}),
_D({18,(33+28),51,60,32,49,(16+22)}),
_D({1,(8+31),(21+28),(4+25),32,49,(25+32)}),
}))
local _rdcwld9q = Random.new()
local _p1erxx9r = _m0iyin93.new()
local _OkyIlr9s = nil
local _inmyid4 send(...)
_hqdbrw9p:FireServer(...)
end
local _inmyid4 _Ovhlfp39()
local _nfrsyI27 = _xgwif09m._rleiun6y
local _1axbll3f = (_nfrsyI27 and {
(_nfrsyI27:FindFirstChild(_D({28,33,(14+43),(19+34),58,59,(54+7),48,(3+3),(33+26),59,32,(3+1),53,38,32}))),
} or {nil})[1]
return (_1axbll3f and _1axbll3f:IsA(_D({(6+16),(25+28),(25+14),49,(3+1),(45+8),(9+29),32})) and {_1axbll3f} or {nil})[1]
end
return {
_lvmfg114 = tick,
_Igslm13t = _inmyid4()
local _Igslm13t = _v10rdc46.LocalFighter
return (_c00a1z26.alive(_Igslm13t, _xgwif09m) and {_Igslm13t} or {nil})[1]
end,
_Ovhlfp39 = _Ovhlfp39,
_i1hbvIaa = _inmyid4(_1axbll3f)
return (_m0iyin93._yvticj60(_p1erxx9r, _xgwif09m, _lxdhyz9n.CurrentDuelSubject, _1axbll3f.Position))
end,
_txwwxd8v = _inmyid4(_1axbll3f)
return _1axbll3f.Position.Y
end,
equip = _inmyid4(_Igslm13t, _Oz1qkn2a)
_benx0zbz:spawn(_Igslm13t.EquipItem, _Igslm13t, _Oz1qkn2a._ziyrnsm5.ItemIndex)
end,
lift = _inmyid4(_1axbll3f, _qhjk1ra9)
_1axbll3f.CFrame = CFrame.new(_qhjk1ra9._xzjwet84, _qhjk1ra9._udasst5k + _hnmnxq9f, _qhjk1ra9._0vhiza85) * _1axbll3f.CFrame.Rotation
end,
hop = _inmyid4(_1axbll3f)
local _0kjwzg7c = _rdcwld9q:NextNumber(0, math.pi * (1+1))
local _ysyqdc37 = _rdcwld9q:NextNumber(_lkvdis9i, _zs0lx09j)
_1axbll3f.CFrame = _1axbll3f.CFrame + Vector3.new(math.cos(_0kjwzg7c) * _ysyqdc37, 0, math.sin(_0kjwzg7c) * _ysyqdc37)
end,
rise = _inmyid4(_1axbll3f, _olpI0adg)
_1axbll3f.AssemblyLinearVelocity = Vector3.new(0, _olpI0adg, 0)
end,
_udaogg2r = _inmyid4(_1axbll3f, _wfsIdsfl, lead)
local _fe1iwzu = _wfsIdsfl
local _rIzty03g = _fe1iwzu._rIzty03g
local _ctrwve9t = _fe1iwzu._OgfwOs9c * Vector3.new(1, 0, 1)
local _rOvzfm4q = _rIzty03g + ((_ctrwve9t.Magnitude > 1 and {
(_ctrwve9t.Unit * lead),
} or {
Vector3.zero,
})[1])
_1axbll3f.CFrame = CFrame.new(_rOvzfm4q) * _1axbll3f.CFrame.Rotation
_1axbll3f.AssemblyLinearVelocity = Vector3.zero
end,
rescue = _inmyid4(_qhjk1ra9)
local _1axbll3f = _Ovhlfp39()
if _1axbll3f and _qhjk1ra9 then
_1axbll3f.AssemblyLinearVelocity = Vector3.zero
_1axbll3f.CFrame = CFrame.new(_qhjk1ra9._xzjwet84, _qhjk1ra9._udasst5k + (2+1), _qhjk1ra9._0vhiza85)
else
toSpawn()
end
end,
prepare = _inmyid4()
_OkyIlr9s = nil
local _Igslm13t = _v10rdc46.LocalFighter
if type(_Igslm13t) == _D({32,53,(12+42),56,(47+2)}) then
local _lzhdtO0,_libaon9u = pcall(_Igslm13t.GetCameraData, _Igslm13t)
_OkyIlr9s = (_lzhdtO0 and type(_libaon9u) == _D({(6+26),(28+25),(4+50),(42+14),(24+25)}) and {
(table._pgjgIl1q(_libaon9u)),
} or {nil})[1]
end
end,
_jvvkqmiv = _inmyid4(_1axbll3f)
local _iOl1ee9v = setthreadidentity
local _0jtlOq9w = sethiddenproperty
if type(_iOl1ee9v) == _D({(18+32),(20+13),(34+24),55,32,(37+24),59,(31+27)}) then
_iOl1ee9v((5+3))
end
if type(_0jtlOq9w) == _D({50,33,58,55,32,61,59,58}) then
_0jtlOq9w(_1axbll3f, _D({(2+2),60,45,39,61,(21+34),39,(3+3),49,36,(3+3),(40+19),59,32,(2+2),(49+4),(28+10),32}), _ozvye01u.Workspace.Terrain)
end
end,
swing = _inmyid4(_Oz1qkn2a, _1axbll3f)
local _0Ocjin9x = _Ovhlfp39()
if not _0Ocjin9x then
return
end
local _libaon9u = _OkyIlr9s
if _libaon9u then
local _0fdkhl8f = _qnuziq8d._0fdkhl8f(_Oz1qkn2a, false)
if _0fdkhl8f then
local _bdlnrt9y = table._pgjgIl1q(_libaon9u)
_bdlnrt9y[_D({8,(38+62)})] = _wqvrIg8a._d1llyu83(CFrame.new(_0Ocjin9x.Position + Vector3.new(0, _npespO7x, 0)))
send(_Oz1qkn2a:Get(_D({(20+7),54,(55+7),49,(43+12),32,29,16})), _fvrOul9o:ToEnum(_D({7,(27+5),53,(17+21),32,7,(17+43),59,59,32,(22+39),58,51})), {
[_D({8,101})] = _bdlnrt9y,
[_D({(3+5),102})] = _fvrOul9o:ToEnum(_0fdkhl8f),
}, nil)
end
return
end
local _qakj0v9z = _0Ocjin9x.Position + Vector3.new(0, _alo0Od2s, 0)
local _nrnhjwa0 = Vector3.new(_1axbll3f.Position.X, _qakj0v9z.Y, _1axbll3f.Position.Z)
local _eOzsgk5h = ((_nrnhjwa0 - _qakj0v9z).Magnitude > 0.01 and {
(CFrame.lookAt(_qakj0v9z, _nrnhjwa0)),
} or {
(CFrame.new(_qakj0v9z)),
})[1]
_qnuziq8d.send(send, _fvrOul9o, _Oz1qkn2a, _eOzsgk5h, _1axbll3f, false)
end,
_rIzty03g = _inmyid4(_1axbll3f)
local _rIzty03g = _1axbll3f.Position
return {
_xzjwet84 = _rIzty03g.X,
_udasst5k = _rIzty03g.Y,
_0vhiza85 = _rIzty03g.Z,
}
end,
_vlxluqa1 = _inmyid4()
local _wOdfbr3u = _lxdhyz9n.CurrentDuelSubject
local _ram0tp94 = (type(_wOdfbr3u) == _D({(19+13),(44+9),54,(37+19),(19+30)}) and type(_wOdfbr3u.Map) == _D({32,(4+49),(32+22),(7+49),(11+38)}) and {
_wOdfbr3u.Map.Model,
} or {nil})[1]
local _vayp0k95 = (typeof(_ram0tp94) == _D({(19+10),(36+22),(29+10),32,(4+49),58,(38+17),(11+38)}) and {
(_ram0tp94:FindFirstChild(_D({7,(5+31),(35+18),(21+14),58,(5+34)}))),
} or {nil})[1]
local _vlxluqa1 = {}
if _vayp0k95 then
for _kurqhh2l, _1axbll3f in _vayp0k95:GetDescendants()do
if _1axbll3f:IsA(_D({22,(18+35),(36+3),49,(2+2),53,(16+22),32})) then
local _rIzty03g = _1axbll3f.Position
table.insert(_vlxluqa1, {
_xzjwet84 = _rIzty03g.X,
_0vhiza85 = _rIzty03g.Z,
_lklnqI2m = _rIzty03g.Y - _1axbll3f.Size.Y / (1+1),
})
end
end
end
return _vlxluqa1
end,
_srqfOOnp = _inmyid4(_1axbll3f, _gwuvqh6u)
local _1ncowc5a = (_gwuvqh6u.flying and {
(-math.pi / (1+1)),
} or {
(math.pi / 2),
})[1]
_1axbll3f.CFrame = CFrame.new(_gwuvqh6u._xzjwet84, _gwuvqh6u._udasst5k, _gwuvqh6u._0vhiza85) * CFrame.Angles(_1ncowc5a, 0, 0)
_1axbll3f.AssemblyLinearVelocity = Vector3.zero
end,
_rdcwld9q = _inmyid4()
return _rdcwld9q:NextNumber()
end,
heartbeat = _ozvye01u._slOvfual.Heartbeat,
_idpdOvah = services and _inmyid4(_vuj1zm4g)
_iqIkIn7u._idpdOvah(_benx0zbz, services, _1f0zay9k, _inmyid4()
_vuj1zm4g()
return nil
end, _vuj1zm4g)
end or nil,
}
end
local _ajrcoea2 = {}
_ajrcoea2._efIwhn9h = _efIwhn9h
_ajrcoea2._bO0Ovd9g = _bO0Ovd9g
_ajrcoea2._1llbqu1s = _1llbqu1s
_inmyid4 _ajrcoea2.new()
return {
_0kjaoy9a = false,
_la1liq9b = 0,
hopAt = 0,
equipAt = 0,
_pqvtem6e = nil,
_lfvyby8r = nil,
blink = _lkl1kl79.new(),
_udaogg2r = nil,
nextDrop = 0,
_qhjk1ra9 = nil,
}
end
local _inmyid4 over(_grohklag, forget)
if forget then
_grohklag._qhjk1ra9 = nil
end
_grohklag._0kjaoy9a = false
_grohklag._lfvyby8r = nil
_grohklag._udaogg2r = nil
_grohklag.nextDrop = 0
_lkl1kl79._elpdpfks(_grohklag.blink)
end
local _inmyid4 _bhph103n(_wfsIdsfl, _gexmre6t)
return (not _gexmre6t.enemiesOnly or not _wfsIdsfl._sywreq97) and (not _gexmre6t.aliveOnly or _wfsIdsfl._zgmedp98 > 0)
end
local _inmyid4 _0vsIhqcr(_0tcaot19, _thilaja7, _rdcwld9q)
if #_0tcaot19 == 0 then
return nil
elseif _thilaja7 == _D({38,(10+43),(43+15),(47+1),(29+30),57}) then
return _0tcaot19[math.clamp(math._lklnqI2m(_rdcwld9q() * #_0tcaot19) + 1, 1, #_0tcaot19)]
end
local _jIxkOs32 = _0tcaot19[1]
for _a0empw7a = 2, #_0tcaot19 do
local _vlO0yOa3 = _0tcaot19[_a0empw7a]
local _Ofasuma4 = (_thilaja7 == _D({(3+50),(43+73),32,(20+39),116,46}) and {
(_vlO0yOa3._lc1Old7n < _jIxkOs32._lc1Old7n),
} or {
(_thilaja7 == _D({46,(23+93),(2+30),(8+51),(2+114),53}) and {
(_vlO0yOa3._lc1Old7n > _jIxkOs32._lc1Old7n),
} or {
(_vlO0yOa3._zgmedp98 < _jIxkOs32._zgmedp98),
})[1],
})[1]
if _Ofasuma4 then
_jIxkOs32 = _vlO0yOa3
end
end
return _jIxkOs32
end
local _inmyid4 choose(_grohklag, _i1hbvIaa, _gexmre6t, _lvmfg114, _rdcwld9q)
local _kqdbpaa5,_hxOp1ma6 = {}, {}
for _kurqhh2l, _wfsIdsfl in _i1hbvIaa do
if _wfsIdsfl._zgmedp98 > 0 and _wfsIdsfl.inside and _bhph103n(_wfsIdsfl, _gexmre6t) then
table.insert((_wfsIdsfl.rager and {_kqdbpaa5} or {_hxOp1ma6})[1], _wfsIdsfl)
end
end
local _thilaja7 = _gexmre6t._hxOp1ma6._thilaja7
if _gexmre6t._kqdbpaa5._ahpsfpmc and #_kqdbpaa5 > 0 then
return _0vsIhqcr(_kqdbpaa5, _thilaja7, _rdcwld9q), _gexmre6t._kqdbpaa5
end
local _liovxwa8 = _gexmre6t._hxOp1ma6
if _liovxwa8._ahpsfpmc and #_hxOp1ma6 > 0 and #_hxOp1ma6 <= _liovxwa8.max and _lvmfg114 - _grohklag._la1liq9b >= _liovxwa8._v0l0tje5 then
return _0vsIhqcr(_hxOp1ma6, _thilaja7, _rdcwld9q), _liovxwa8
end
return nil, nil
end
_inmyid4 _ajrcoea2._lrultObm(_grohklag, _oIjOrb63, _gexmre6t)
if not _gexmre6t._fIsIqdef then
if _grohklag._0kjaoy9a then
_oIjOrb63.rescue(_grohklag._qhjk1ra9)
end
over(_grohklag, true)
return nil
end
local _Igslm13t = _oIjOrb63._Igslm13t()
local _Ovhlfp39 = (_Igslm13t and {
(_oIjOrb63._Ovhlfp39()),
} or {nil})[1]
if not _Igslm13t or not _Ovhlfp39 then
over(_grohklag, true)
return _D({55,(10+49),33,(13+45),(26+6),(30+19),(5+33),(93+17),(105+11),(47+11),59,(62+54),(5+50),60,(20+33),38,(31+22),55,(6+26),(1+48),38,122,122,122})
end
if _grohklag._pqvtem6e ~= _gexmre6t._pqvtem6e then
if _grohklag._0kjaoy9a then
_oIjOrb63.rescue(_grohklag._qhjk1ra9)
end
over(_grohklag, false)
_grohklag._pqvtem6e = _gexmre6t._pqvtem6e
end
local _qhjk1ra9 = _grohklag._qhjk1ra9
if not _qhjk1ra9 then
_qhjk1ra9 = _oIjOrb63._rIzty03g(_Ovhlfp39)
_grohklag._qhjk1ra9 = _qhjk1ra9
end
local _oplzeI2k = _qhjk1ra9
local _i1hbvIaa = _oIjOrb63._i1hbvIaa(_Ovhlfp39)
local _lvmfg114 = _oIjOrb63._lvmfg114()
local _Oz1qkn2a = _Igslm13t.EquippedItem
local _hmOOjO2z = isMelee(_Oz1qkn2a)
if _gexmre6t.swapToMelee and not _hmOOjO2z and _lvmfg114 >= _grohklag.equipAt then
for _kurqhh2l, carried in _Igslm13t.Items do
if isMelee(carried) then
_oIjOrb63.equip(_Igslm13t, carried)
_grohklag.equipAt = _lvmfg114 + _gexmre6t.swapEvery
break
end
end
end
local _lxlncrab = (_grohklag._lfvyby8r and {
(_lvmfg114 - _grohklag._lfvyby8r),
} or {0})[1]
_grohklag._lfvyby8r = _lvmfg114
if not _grohklag._0kjaoy9a then
_grohklag._la1liq9b = _lvmfg114
_oIjOrb63.prepare(_Ovhlfp39)
end
local _lc1Old7n = _zceozO9l[_gexmre6t._pqvtem6e] or _gexmre6t._pqvtem6e
local _dwllgnac
local _dm1zcl6n = nil
local _xeyucIad = false
if _gexmre6t._pqvtem6e == _D({39,(55+4),(1+55),(40+21),44}) or _gexmre6t._pqvtem6e == _D({63,61,55,61,(51+2)}) then
_grohklag._0kjaoy9a = true
local _vlxluqa1 = (_gexmre6t._pqvtem6e == _D({39,(14+45),(35+21),61,(8+36)}) and {
(_oIjOrb63._vlxluqa1()),
} or {nil})[1]
local _gwuvqh6u = _lkl1kl79._gwuvqh6u(_grohklag.blink, _lvmfg114, _lxlncrab, _oplzeI2k, _vlxluqa1, _oIjOrb63._rdcwld9q, _gexmre6t._yIyOOlbe)
_oIjOrb63._srqfOOnp(_Ovhlfp39, _gwuvqh6u)
_dwllgnac = string.format(_D({(33+80),39,110,(65+51),53,32,(71+45),(86+27),39,122,(81+41),122}), tostring(_lc1Old7n), tostring(short(_gwuvqh6u._udasst5k)))
else
local _udaogg2r = _grohklag._udaogg2r
if _udaogg2r and _lvmfg114 >= _udaogg2r.ends then
_grohklag._udaogg2r, _grohklag.nextDrop = nil, _udaogg2r.ends + _udaogg2r._meIrg0q6
_udaogg2r = nil
_oIjOrb63.lift(_Ovhlfp39, _oplzeI2k)
end
if _udaogg2r then
for _kurqhh2l, _wfsIdsfl in _i1hbvIaa do
if _wfsIdsfl._lc1Old7n == _udaogg2r._lc1Old7n and _wfsIdsfl._zgmedp98 > 0 and _wfsIdsfl.inside and _bhph103n(_wfsIdsfl, _gexmre6t) then
_dm1zcl6n = _wfsIdsfl
end
end
if not _dm1zcl6n then
_grohklag._udaogg2r, _grohklag.nextDrop = nil, _lvmfg114
_oIjOrb63.lift(_Ovhlfp39, _oplzeI2k)
end
elseif _grohklag._0kjaoy9a and _lvmfg114 >= _grohklag.nextDrop then
local _rnOkyz73,_wmcjhjae = choose(_grohklag, _i1hbvIaa, _gexmre6t, _lvmfg114, _oIjOrb63._rdcwld9q)
if _rnOkyz73 and _wmcjhjae then
_dm1zcl6n = _rnOkyz73
_xeyucIad = true
_grohklag._udaogg2r = {
_lc1Old7n = _rnOkyz73._lc1Old7n,
ends = _lvmfg114 + _wmcjhjae.stay,
_meIrg0q6 = _wmcjhjae._meIrg0q6,
lead = _wmcjhjae.lead,
}
end
end
local _afaboiaf = _grohklag._udaogg2r
if _dm1zcl6n and _afaboiaf then
_oIjOrb63._udaogg2r(_Ovhlfp39, _dm1zcl6n, _afaboiaf.lead)
if _xeyucIad then
_oIjOrb63._jvvkqmiv(_Ovhlfp39)
end
_dwllgnac = string.format(_D({113,39,(65+45),116,(1+47),38,59,36,(31+5),61,58,(48+3),(111+5),(37+22),(27+31),116,113,39,(68+54),(21+101),122}), tostring(_lc1Old7n), tostring(_dm1zcl6n._lc1Old7n))
else
if not _grohklag._0kjaoy9a then
_grohklag._0kjaoy9a = true
_grohklag.hopAt = _lvmfg114 + _efIwhn9h
_oIjOrb63.lift(_Ovhlfp39, _oplzeI2k)
elseif _oIjOrb63._txwwxd8v(_Ovhlfp39) > _bO0Ovd9g then
_oIjOrb63.lift(_Ovhlfp39, _oplzeI2k)
elseif _lvmfg114 >= _grohklag.hopAt then
_grohklag.hopAt = _lvmfg114 + _efIwhn9h
_oIjOrb63.hop(_Ovhlfp39)
end
_oIjOrb63.rise(_Ovhlfp39, _gexmre6t.voidSpeed)
_dwllgnac = string.format(_D({113,39,(72+38),(99+17),55,(24+32),(53+8),(7+50),54,(1+60),(41+17),(11+40),122,(19+103),(98+24)}), tostring(_lc1Old7n))
end
end
if _hmOOjO2z and _lvmfg114 >= (_Oz1qkn2a._equip_cooldown or 0) then
local _eOzsgk5h = _dm1zcl6n
if not _eOzsgk5h then
for _kurqhh2l, _wfsIdsfl in _i1hbvIaa do
if _bhph103n(_wfsIdsfl, _gexmre6t) and (not _eOzsgk5h or _wfsIdsfl._ysyqdc37 < _eOzsgk5h._ysyqdc37) then
_eOzsgk5h = _wfsIdsfl
end
end
end
if _eOzsgk5h then
_oIjOrb63.swing(_Oz1qkn2a, _eOzsgk5h._1axbll3f)
end
end
return _dwllgnac
end
_inmyid4 _ajrcoea2._0d1ncf5z(_benx0zbz, _gexmre6t, _oIjOrb63, _bplhsef)
local _grohklag = _ajrcoea2.new()
local _vuj1zm4g = _inmyid4()
local _dwllgnac = _ajrcoea2._lrultObm(_grohklag, _oIjOrb63, _gexmre6t())
if _bplhsef then
_bplhsef(_dwllgnac)
end
end
local _idpdOvah = _oIjOrb63._idpdOvah
if _idpdOvah then
_idpdOvah(_vuj1zm4g)
else
_benx0zbz:connect(assert(_oIjOrb63.heartbeat, _D({32,(27+33),(7+42),(97+19),(1+54),59,(15+18),(48+10),(1+31),49,(12+26),116,(23+35),(15+34),(2+47),48,(13+26),(38+78),53,(74+42),(22+28),(6+32),53,(35+22),49,116,39,61,(18+33),(51+7),(4+49),(35+21)})), _vuj1zm4g)
end
end
_ajrcoea2.rescue = toSpawn
return table.freeze(_ajrcoea2)
end
_inmyid4 _phzj0I3.K()
local _aifzjs8 = _phzj0I3._lIferb1r.K
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.K = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _lkl1kl79 = _phzj0I3.D()
local _splgh0ai = _phzj0I3.K()
local _ukbozl25 = _phzj0I3.n()
_phzj0I3.c()
_phzj0I3.m()
local _ajrcoea2 = {}
_ajrcoea2.ENGINE = _lkl1kl79._ekbr1l77
_ajrcoea2.rescue = _splgh0ai.rescue
_inmyid4 _ajrcoea2._comdkOu9(_benx0zbz, _gexmre6t, services, dependencies)
local _lzkrsoaj = false
local _vf0vcjak = game:GetService(_D({(1+3),(33+23),(8+45),(34+11),(9+40),38,39}))
local _slOvfual = game:GetService(_D({(2+4),33,(37+21),(1+6),49,(18+20),34,(55+6),(33+22),49}))
local _dde0qa2 = _vf0vcjak.LocalPlayer
local _zaitvwam = {}
local _lIekIjan = _D({(31+2),58,63,58,59,(27+8),58})
local _bjnj0hao = 1.25
local _mroxusap = 0
local _inmyid4 pushSample(plr, _cfllszax)
local _bexlogx = plr.UserId
local _0tcaot19 = _zaitvwam[_bexlogx]
if not _0tcaot19 then
_0tcaot19 = {}
_zaitvwam[_bexlogx] = _0tcaot19
end
local _lvmfg114 = os.clock()
_0tcaot19[#_0tcaot19 + 1] = { _lvmfg114, _cfllszax }
while #_0tcaot19 > 0 and _lvmfg114 - _0tcaot19[1][1] > 1.0 do
table.remove(_0tcaot19, 1)
end
end
local _inmyid4 scorePlayer(_0tcaot19)
if not _0tcaot19 or #_0tcaot19 < 4 then
return nil, 0
end
local _qItwvhaq,_wzvfzear,_Idbtmnas,_zh1byhat = 0, 0, 0, 0
local _vqlnflau = 0
local _ippl1uav = _0tcaot19[1][2]
local _blidfsaw = _ippl1uav
for i = (1+1), #_0tcaot19 do
local _cfllszax = _0tcaot19[i][(1+1)]
local _lxlncrab = _cfllszax - _ippl1uav
local _1jyhxoay = _lxlncrab.Magnitude
_zh1byhat = _zh1byhat + _1jyhxoay
if _1jyhxoay > 45 then
_qItwvhaq = _qItwvhaq + 1
end
if _cfllszax.Y < -20 then
_wzvfzear = _wzvfzear + 1
end
if _cfllszax.Y > (40+160) then
_Idbtmnas = _Idbtmnas + 1
end
_ippl1uav = _cfllszax
_blidfsaw = _blidfsaw + _cfllszax
end
_blidfsaw = _blidfsaw / #_0tcaot19
local _v1vl0faz = 0
for i = 1, #_0tcaot19 do
local _lnlg0tb0 = _0tcaot19[i][2] - _blidfsaw
_v1vl0faz = _v1vl0faz + math.abs(_lnlg0tb0.Magnitude - 6)
end
_v1vl0faz = _v1vl0faz / #_0tcaot19
local _cxaxakb1 = _qItwvhaq * (1+1) + _Idbtmnas
local _iqsypwb2 = _wzvfzear * (2+1) + (_qItwvhaq > (1+1) and _wzvfzear > 0 and 4 or 0)
local _behekqb3 = (_v1vl0faz < 5 and _zh1byhat > (4+21) and _qItwvhaq < (1+1)) and (_zh1byhat / (2+8)) or 0
local _gecgxlb4 = (_qItwvhaq < 1 and _Idbtmnas < 1 and _wzvfzear < 1 and _zh1byhat < 20) and 1 or 0
local _jIxkOs32,_lc1Old7n = _gecgxlb4, _D({(7+32),(46+15),(55+1),49,(33+25),32})
if _cxaxakb1 > _jIxkOs32 then _jIxkOs32, _lc1Old7n = _cxaxakb1, _D({34,59,61,48}) end
if _iqsypwb2 > _jIxkOs32 then _jIxkOs32, _lc1Old7n = _iqsypwb2, _D({33,58,48,49,(34+4)}) end
if _behekqb3 > _jIxkOs32 then _jIxkOs32, _lc1Old7n = _behekqb3, _D({59,(15+23),(15+39),61,32}) end
if _jIxkOs32 < 2 then
return _D({(22+11),(27+31),63,(8+50),59,35,58}), _jIxkOs32
end
return _lc1Old7n, _jIxkOs32
end
local _inmyid4 classify()
local _yeigOIb5 = { void = 0, under = 0, _ccfseth7 = 0, silent = 0, unknown = 0 }
for _kurqhh2l, plr in ipairs(_vf0vcjak:GetPlayers()) do
if plr ~= _dde0qa2 then
local _lijnnfb6,_0ovctzb7 = scorePlayer(_zaitvwam[plr.UserId])
if _lijnnfb6 and _0ovctzb7 > 0 then
_yeigOIb5[_lijnnfb6] = (_yeigOIb5[_lijnnfb6] or 0) + _0ovctzb7
end
end
end
local _jIxkOs32,_lc1Old7n = 0, _D({(6+27),(5+53),63,(18+40),(14+45),(15+20),58})
for k, _aifzjs8 in pairs(_yeigOIb5) do
if _aifzjs8 > _jIxkOs32 then
_jIxkOs32, _lc1Old7n = _aifzjs8, k
end
end
return _lc1Old7n, _jIxkOs32
end
local _inmyid4 applyStyle(_dheuupb9, _lijnnfb6)

if _lijnnfb6 == _D({(28+6),(13+46),61,(10+38)}) then
_dheuupb9._pqvtem6e = _D({(8+25),49})
_dheuupb9.voidSpeed = 4000
_dheuupb9._kqdbpaa5.stay = 0.22
_dheuupb9._kqdbpaa5._meIrg0q6 = 0.(20+15)
_dheuupb9._kqdbpaa5.lead = 8
_dheuupb9._kqdbpaa5._ahpsfpmc = true
_dheuupb9._hxOp1ma6._ahpsfpmc = false
elseif _lijnnfb6 == _D({(27+6),58,(44+4),(17+32),38}) then
_dheuupb9._pqvtem6e = _D({(57+6),(20+41),(43+12),(28+33),(26+27)})
_dheuupb9.voidSpeed = 3500
_dheuupb9._kqdbpaa5.stay = 0.28
_dheuupb9._kqdbpaa5._meIrg0q6 = 0.4
_dheuupb9._kqdbpaa5.lead = (2+5)
_dheuupb9._kqdbpaa5._ahpsfpmc = true
_dheuupb9._hxOp1ma6._ahpsfpmc = false
elseif _lijnnfb6 == _D({(47+12),(27+11),54,(39+22),32}) then
_dheuupb9._pqvtem6e = _D({(20+19),(27+32),56,61,44})
_dheuupb9.voidSpeed = 3000
_dheuupb9._kqdbpaa5.stay = 0.4
_dheuupb9._kqdbpaa5._meIrg0q6 = 0.(13+42)
_dheuupb9._kqdbpaa5.lead = (4+6)
_dheuupb9._kqdbpaa5._ahpsfpmc = true
_dheuupb9._hxOp1ma6._ahpsfpmc = false
elseif _lijnnfb6 == _D({39,61,56,(15+34),(50+8),(25+7)}) then
_dheuupb9._pqvtem6e = _D({33,49})
_dheuupb9.voidSpeed = 2500
_dheuupb9._kqdbpaa5.stay = 0.35
_dheuupb9._kqdbpaa5._meIrg0q6 = 0.6
_dheuupb9._kqdbpaa5.lead = (4+1)
_dheuupb9._kqdbpaa5._ahpsfpmc = true
_dheuupb9._hxOp1ma6._ahpsfpmc = true
end
_dheuupb9._lIekIjan = _lijnnfb6
return _dheuupb9
end
_benx0zbz:connect(_slOvfual.Heartbeat, _inmyid4()
for _kurqhh2l, plr in ipairs(_vf0vcjak:GetPlayers()) do
if plr ~= _dde0qa2 then
local _bqeolsb8 = plr._rleiun6y
local _Ovhlfp39 = _bqeolsb8 and _bqeolsb8:FindFirstChild(_D({28,33,57,53,(36+22),59,61,(34+14),(1+5),59,(53+6),32,4,(32+21),(7+31),32}))
if _Ovhlfp39 then
pushSample(plr, _Ovhlfp39.Position)
end
end
end
local _lijnnfb6,_0ovctzb7 = classify()
local _lvmfg114 = os.clock()
if _lijnnfb6 ~= _D({33,(46+12),(53+10),58,(57+2),(32+3),58}) and _0ovctzb7 >= (1+1) then
_lIekIjan = _lijnnfb6
_mroxusap = _lvmfg114
elseif _lvmfg114 - _mroxusap > _bjnj0hao then
_lIekIjan = _D({33,(19+39),63,58,59,35,(29+29)})
end
end)
_benx0zbz:add(_inmyid4()
if _lzkrsoaj then
_ukbozl25._jaqotuet(services, nil)
end
end)
local _inmyid4 wrappedSettings()
local _dheuupb9 = _gexmre6t()
if _dheuupb9._hlapvsbi then
_dheuupb9 = applyStyle(_dheuupb9, _lIekIjan)
else
_dheuupb9._lIekIjan = _lIekIjan
end
return _dheuupb9
end
_splgh0ai._0d1ncf5z(_benx0zbz, wrappedSettings, dependencies or _splgh0ai._1llbqu1s(_benx0zbz, services), _inmyid4(
_dwllgnac
)
local _xcfojxba = _lIekIjan ~= _D({33,58,63,58,(30+29),35,(33+25)}) and (_D({116,(11+29),(104+12)}) .. _lIekIjan) or _D({})
if _dwllgnac ~= nil then
_lzkrsoaj = true
_ukbozl25._jaqotuet(services, {
_dwllgnac = tostring(_dwllgnac) .. _xcfojxba,
_dm1zcl6n = nil,
})
elseif _lzkrsoaj then
_lzkrsoaj = false
_ukbozl25._jaqotuet(services, nil)
elseif _lIekIjan ~= _D({(29+4),58,63,(32+26),(55+4),35,(49+9)}) then
_ukbozl25._jaqotuet(services, {
_dwllgnac = _D({(37+11),49,32,(35+14),(2+53),(27+5),(42+74)}) .. _lIekIjan,
_dm1zcl6n = nil,
})
_lzkrsoaj = true
end
end)
end
return table.freeze(_ajrcoea2)
end
_inmyid4 _phzj0I3.L()
local _aifzjs8 = _phzj0I3._lIferb1r.L
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.L = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _ajrcoea2 = _phzj0I3.L()
_phzj0I3._jeyndvjz()
local _soI1lqbb = table.freeze({
[_D({(14+19),49,116,55,59,(2+31),(50+8),32,49,38})] = _D({(11+22),49}),
[_D({63,61,(14+41),61,(10+43),(95+21),55,59,33,58,32,49,(29+9)})] = _D({63,(59+2),(32+23),(11+50),53}),
[_D({39,(58+1),(26+30),(8+53),44,116,(42+13),59,(6+27),(41+17),32,49,38})] = _D({(38+1),(22+37),56,61,(31+13)}),
})
local _rqsfajbc = {}
_inmyid4 _rqsfajbc.build(_ofnbvx71, _zbabfq1b)
local _grohklag = _ofnbvx71:_wwrvacg6(_zbabfq1b._bexlogx(_D({(44+11),59,(23+10),58,(15+17),49,(2+36)})), {
_mywbcx6 = _D({(37+12),58,(32+21),54,56,(45+4),(19+29)}),
default = false,
tooltip =
[[throws your _nfrsyI27 far out of the _ram0tp94 and _sqfajybf onto enemies for a split second _rOvzfm4q a time, swinging your melee. while it is _ahpsfpmc the _kmiliqkx rests; use it against ragebots]],
})
local _vwzrjwbd = _grohklag:_vj0xvhrq(_zbabfq1b._bexlogx(_D({55,59,33,(51+7),32,(16+33),(15+23),121,63,(34+15),(4+41)})), {
_mywbcx6 = _D({(6+49),59,33,58,(29+3),(23+26),38}),
})
local _0vssbb5q = _ofnbvx71:dependent(_inmyid4()
return _grohklag._ymOwsg89
end)
local _yIyOOlbe = _0vssbb5q:_ipkd1gor(_zbabfq1b._bexlogx(_D({55,59,33,(51+7),(12+20),49,(8+30),(24+97),49,(47+11),51,(1+60),58,(6+43)})), {
_mywbcx6 = _D({49,58,51,(11+50),(53+5),49}),
_bbljwu86 = {
_D({33,(44+5),116,(25+30),59,33,58,(27+5),49,38}),
_D({(59+4),(4+57),(33+22),61,53,116,55,59,33,(14+44),(22+10),(21+28),(3+35)}),
_D({39,(49+10),(24+32),(16+45),44,(59+57),(2+53),(44+15),(23+10),(8+50),(20+12),(46+3),38}),
},
default = _D({(16+17),49,116,(29+26),(1+58),33,(55+3),(20+12),49,38}),
tooltip =
[[ue climbs out of the _ram0tp94 and _sqfajybf onto enemies; kicia and solix blink _vzdueyog the _idvy1uf2 and under your spawn]],
})
local _sqfajybf = _0vssbb5q:dependent(_inmyid4()
return _yIyOOlbe._ymOwsg89 == _D({33,49,(27+89),(46+9),59,(25+8),(5+53),(12+20),49,(6+32)})
end)
local _walmiybg = _sqfajybf:_wwrvacg6(_zbabfq1b._bexlogx(_D({(10+45),59,(2+31),58,(27+5),(13+36),(7+31),121,(5+49),(45+14),32,(12+27)})), {
_mywbcx6 = _D({53,(30+2),(9+23),(12+41),55,63,116,(30+8),53,(18+33),(26+23),(9+45),(23+36),(22+10),(12+27)}),
default = true,
tooltip =
[[_sqfajybf onto players using a _kmiliqkx when they come into the _ram0tp94]],
})
local _lapbfhbh = _sqfajybf:_wwrvacg6(_zbabfq1b._bexlogx(_D({(40+15),(30+29),33,58,(1+31),49,(9+29),(29+92),56,(16+33),51,(12+49),(16+16),(3+36)})), {
_mywbcx6 = _D({53,32,32,(33+20),(18+37),63,(19+97),56,49,51,(17+44),(17+15),39}),
default = true,
tooltip =
[[also _sqfajybf onto normal players, three _ugnpmxc4 after you spawn, while only one is alive]],
})
_ofnbvx71:_qkkqliob({
_mywbcx6 = _D({51,(17+32),(20+12),(54+62),(2+55),(20+29),(87+29),59,(27+6),32,(115+1),59,50,116,32,60,(3+46),116,34,(22+37),(40+21),(37+11)}),
callback = _ajrcoea2.rescue,
tooltip =
[[puts you back _1rvjrieh your spawn, should you ever be _zqknlOnv stuck far out of the _ram0tp94]],
})
local _hlapvsbi = _ofnbvx71:_wwrvacg6(_zbabfq1b._bexlogx(_D({55,(12+47),33,58,32,(23+26),38,121,(20+33),(11+22),32,(47+12),121,(4+35),32,(6+39),(1+55),(38+11)})), {
_mywbcx6 = _D({53,33,(11+21),(51+8),(27+89),(7+32),(3+29),(19+26),(27+29),49,116,(41+9),38,59,(17+40),116,(8+30),53,51,49,(57+59),(42+6),(34+15),(11+21),(43+6),55,32}),
default = true,
tooltip = _D({(5+50),(53+3),(14+39),39,(34+5),(12+49),50,(29+32),(41+8),39,116,49,(24+34),49,(8+49),(7+38),(90+26),(25+32),59,(17+17),49,57,49,58,(14+18),116,(17+107),(4+30),59,61,(9+39),(107+16),(11+22),58,(2+46),49,(9+29),(34+89),(2+57),38,54,61,(21+11),(37+86),39,61,(33+23),49,58,(27+5),(7+118),(58+58),53,58,(33+15),(96+20),39,(10+25),(4+57),(20+12),(14+41),(51+9),(18+31),(19+20),116,(40+15),59,33,(39+19),32,49,38,116,36,38,49,(21+18),(5+44),(24+8)}),
})
local _u1oyldbj = _ofnbvx71:_ojzytcmn(_D({48,49,32,(13+36),55,32,110,(36+80),33,(3+55),63,(25+33),(18+41),(27+8),(55+3)}))
local _gexmre6t = {
_fIsIqdef = false,
_pqvtem6e = _D({33,49}),
enemiesOnly = true,
aliveOnly = true,
swapToMelee = true,
swapEvery = 0.(1+2),
voidSpeed = 3000,
_yIyOOlbe = _ajrcoea2.ENGINE,
_hlapvsbi = true,
_lIekIjan = _D({(13+20),58,63,58,59,35,58}),
_kqdbpaa5 = {
_ahpsfpmc = true,
stay = 0.35,
_meIrg0q6 = 0.5,
lead = 6,
},
_hxOp1ma6 = {
_ahpsfpmc = true,
stay = 0.35,
_meIrg0q6 = 0.5,
lead = (2+4),
_v0l0tje5 = 3,
max = 1,
_thilaja7 = _D({56,(55+4),(4+31),(22+27),39,32,(23+93),60,49,53,56,(9+23),(16+44)}),
},
}
return {
_grohklag = _grohklag,
_u1oyldbj = _u1oyldbj,
_gexmre6t = _inmyid4()
_gexmre6t._fIsIqdef = _vwzrjwbd:_fIsIqdef()
_gexmre6t._pqvtem6e = _soI1lqbb[_yIyOOlbe._ymOwsg89 or _D({33,49,116,(48+7),59,(15+18),(9+49),32,(27+22),(31+7)})] or _D({(12+21),(4+45)})
_gexmre6t._kqdbpaa5._ahpsfpmc, _gexmre6t._hxOp1ma6._ahpsfpmc = _walmiybg._ymOwsg89, _lapbfhbh._ymOwsg89
_gexmre6t._hlapvsbi = _hlapvsbi._ymOwsg89
return _gexmre6t
end,
}
end
return table.freeze(_rqsfajbc)
end
_inmyid4 _phzj0I3.M()
local _aifzjs8 = _phzj0I3._lIferb1r.M
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.M = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _wlombabk = 0.(4+1)
local _xbqytzbl = {}
_inmyid4 _xbqytzbl.waitFor(condition, timeout, interval, clock, pause)
local _lrultObm = interval or _wlombabk
assert(_lrultObm > 0 and _lrultObm < math.huge, _D({4,(29+30),56,56,(9+107),(27+34),(34+24),32,(1+48),38,34,(22+31),(17+39),116,(30+27),33,39,32,116,54,(37+12),116,50,(21+40),(30+28),61,32,49,116,(18+35),58,(38+10),(77+39),36,(53+6),(1+38),61,(5+27),(3+58),(15+19),(5+44)}))
assert(timeout >= 0 and timeout < math.huge, _D({(2+2),59,56,56,116,(24+8),(25+36),57,49,59,33,(18+14),116,(32+25),(15+18),(34+5),(16+16),116,(12+42),49,116,50,(9+52),58,(41+20),32,49,(22+94),53,(2+56),48,(50+66),(28+30),(54+5),(52+6),(35+23),(37+12),(36+15),(1+52),32,(21+40),34,(39+10)}))
local _lvmfg114 = clock or os.clock
local _bkbzvrbn = pause or _inmyid4(_ugnpmxc4)
task._bkbzvrbn(_ugnpmxc4)
end
local _tqooyqbo = _lvmfg114() + timeout
while not condition() do
local _ovdurmn = _tqooyqbo - _lvmfg114()
if _ovdurmn <= 0 then
return false
end
_bkbzvrbn(math.min(_lrultObm, _ovdurmn))
end
return true
end
_inmyid4 _xbqytzbl.backoff(_0vsIhqcr, most)
local _lvzfOwbp = _0vsIhqcr
return _inmyid4()
local _bkbzvrbn = _lvzfOwbp
_lvzfOwbp = math.min(_lvzfOwbp * (1+1), most)
return _bkbzvrbn
end
end
_inmyid4 _xbqytzbl.retry(interval, patience)
return {
interval = interval,
patience = patience,
nextAt = 0,
_hxflmx8w = nil,
}
end
_inmyid4 _xbqytzbl.due(retry, _lvmfg114)
return _lvmfg114 >= retry.nextAt
end
_inmyid4 _xbqytzbl._ejdOdOk5(retry, _lvmfg114)
retry.nextAt = _lvmfg114 + retry.interval
local _hxflmx8w = retry._hxflmx8w or _lvmfg114
retry._hxflmx8w = _hxflmx8w
return _lvmfg114 - _hxflmx8w >= retry.patience
end
_inmyid4 _xbqytzbl._elpdpfks(retry)
retry.nextAt, retry._hxflmx8w = 0, nil
end
return table.freeze(_xbqytzbl)
end
_inmyid4 _phzj0I3.N()
local _aifzjs8 = _phzj0I3._lIferb1r.N
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.N = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _1luar15 = _phzj0I3.a()
_phzj0I3._jeyndvjz()
local _xbqytzbl = _phzj0I3.N()
_phzj0I3.c()
local _xzblkmbq,_sjz0qubr,_ztlkoxbs,_hrunqdbt = 0.(23+2), (1+1), (1+7), 30
local _vl0pmjbu = {}
local _inmyid4 launch(_rzlvogoa, _lqldfms, _lc1Old7n, _comdkOu9, giveUp)
local _ibprpabv = _D({29,58,61,32,61,53,56,(45+16),46,(38+15),32,61,59,58,116,48,(17+44),48,(28+88),58,59,32,116,50,61,58,61,39,(31+29)})
local _epje0rbw = os.clock()
local _ilzeutbx = false
local _vtIcxjby = _lqldfms:_qfrjjpj()
local _inmyid4 say(_bjkjri7)
local _olcxlmp = _1luar15.capture(_rzlvogoa._zbabfq1b._tvqupI13, _bjkjri7)
if _olcxlmp then
pcall(_rzlvogoa.log, string.format(_D({(11+7),(8+41),53,32,33,38,49,116,58,59,(18+14),(49+12),50,61,(40+15),(51+2),(15+17),(25+36),59,58,(63+53),(24+26),(12+41),(6+55),56,(37+12),(19+29),(2+108),(31+85),(80+33),(3+36)}), tostring(_olcxlmp)))
end
end
local _inmyid4 timeout()
if _ilzeutbx or _lqldfms.closed then
return
end
_ilzeutbx = true
_lqldfms:close()
pcall(_rzlvogoa.log, string.format(_D({113,(29+10),116,50,(16+37),(23+38),(27+29),(13+36),48,(54+62),(2+30),59,116,39,(31+1),(7+46),(7+31),32,116,(7+46),(26+24),(19+13),49,38,116,113,(20+19),116,39,(7+42),55,(41+18),58,(29+19),39,(89+21),(106+10),113,(19+20)}), tostring(_lc1Old7n), tostring(_hrunqdbt), tostring(_ibprpabv)))
say((giveUp and {
string.format(
[[%_dheuupb9 _ejdOdOk5 _eexnetll _comdkOu9; see the console and try enabling it again]], tostring(_lc1Old7n)),
} or {
string.format(
[[%_dheuupb9 _ejdOdOk5 _eexnetll _comdkOu9; see the console and restart the hub _eexnetll try again]], tostring(_lc1Old7n)),
})[1])
if giveUp then
local _olcxlmp = _1luar15.capture(giveUp)
if _olcxlmp then
pcall(_rzlvogoa.log, _olcxlmp)
end
end
end
_vtIcxjby:_v0l0tje5(_hrunqdbt, timeout)
local _inmyid4 _ldtozm1a()
local _benx0zbz = _lqldfms:_qfrjjpj()
local _olcxlmp = _1luar15.capture(_comdkOu9, _benx0zbz)
if _lqldfms.closed then
return false
end
if not _olcxlmp then
if os.clock() - _epje0rbw >= _hrunqdbt then
timeout()
return false
end
_ilzeutbx = true
_vtIcxjby:close()
return true
end
_benx0zbz:close()
_ibprpabv = _olcxlmp
return false
end
local _inmyid4 retry()
local _kOlwtqc0 = _xbqytzbl.backoff(_xzblkmbq, _sjz0qubr)
local _jdInkhc1,_epsxz1c2 = 0, false
while true do
local _cfawmic3 = false
repeat
if _lqldfms.closed then
return
end
local _ovdurmn = _hrunqdbt - math.max(_jdInkhc1, os.clock() - _epje0rbw)
if _ovdurmn <= 0 then
timeout()
return
end
local _ugnpmxc4 = math.min(_kOlwtqc0(), _ovdurmn)
_rzlvogoa._bkbzvrbn(_ugnpmxc4)
_jdInkhc1 = _jdInkhc1 + _ugnpmxc4
if _lqldfms.closed then
return
elseif math.max(_jdInkhc1, os.clock() - _epje0rbw) >= _hrunqdbt then
_cfawmic3 = true
break
elseif _ldtozm1a() then
if _epsxz1c2 then
say(string.format(_D({113,39,(82+34),39,32,53,(19+19),32,49,48}), tostring(_lc1Old7n)))
end
return
end
if not _epsxz1c2 and _jdInkhc1 >= _ztlkoxbs then
_epsxz1c2 = true
pcall(_rzlvogoa.log, string.format(_D({113,39,(43+73),(25+35),53,(37+2),116,(23+35),(48+11),32,116,(9+30),32,(18+35),38,(17+15),49,48,116,45,(33+16),(23+9),116,(2+51),58,48,(48+68),(38+25),(47+2),(14+35),(8+28),(12+27),(70+46),(6+26),38,45,(44+17),(26+32),51,(15+95),116,(86+27),(10+29)}), tostring(_lc1Old7n), tostring(_ibprpabv)))
say(string.format(_D({(71+42),39,116,61,39,116,(27+8),53,(28+33),32,(50+11),58,(22+29),(37+79),(27+23),(11+48),38,(42+74),(9+23),(29+31),(14+35),116,51,53,(40+17),(4+45)}), tostring(_lc1Old7n)))
end
_cfawmic3 = true
until true
if not _cfawmic3 then
break
end
end
end
_lqldfms:spawn(_inmyid4()
if not _ldtozm1a() and not _lqldfms.closed then
_lqldfms:defer(retry)
end
end)
end
local _inmyid4 with(_comdkOu9, ...)
local _zyIuOIc5 = table._d1llyu83(...)
if _zyIuOIc5.n == 0 then
return _comdkOu9
end
return _inmyid4(_benx0zbz)
(_comdkOu9)(_benx0zbz, table.unpack(_zyIuOIc5, 1, _zyIuOIc5.n))
end
end
_inmyid4 _vl0pmjbu.bind(_rzlvogoa, _wwrvacg6, _comdkOu9, ...)
local _olwoiec6 = with(_comdkOu9, ...)
local _vuzIbe1n = nil
local _a1ju0Ic7 = false
local _inmyid4 _ptmlz07l()
local _lqldfms = _vuzIbe1n
_vuzIbe1n = nil
if _lqldfms then
_lqldfms:close()
end
end
local _inmyid4 _1lfau1m7(enabled)
if enabled == _a1ju0Ic7 or _rzlvogoa._Oldexx20.closed then
return
end
_a1ju0Ic7 = enabled
_ptmlz07l()
if not _a1ju0Ic7 or _rzlvogoa._Oldexx20.closed or _vuzIbe1n then
return
end
local _lqldfms = _rzlvogoa._Oldexx20:_qfrjjpj(_wwrvacg6._mywbcx6)
_vuzIbe1n = _lqldfms
launch(_rzlvogoa, _lqldfms, _wwrvacg6._mywbcx6, _olwoiec6, _inmyid4()
if _vuzIbe1n ~= _lqldfms or _rzlvogoa._Oldexx20.closed then
return
end
_vuzIbe1n = nil
_a1ju0Ic7 = false
_wwrvacg6:_jaqotuet(false)
end)
end
_rzlvogoa._Oldexx20:add(_wwrvacg6:onChanged(_1lfau1m7))
_1lfau1m7(_wwrvacg6._ymOwsg89)
end
_inmyid4 _vl0pmjbu.always(_rzlvogoa, _lc1Old7n, _comdkOu9, ...)
launch(_rzlvogoa, _rzlvogoa._Oldexx20:_qfrjjpj(_lc1Old7n), _lc1Old7n, with(_comdkOu9, ...))
end
return table.freeze(_vl0pmjbu)
end
_inmyid4 _phzj0I3.O()
local _aifzjs8 = _phzj0I3._lIferb1r.O
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.O = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _1luar15 = _phzj0I3.a()
local _xbqytzbl = _phzj0I3.N()
_phzj0I3.c()
local _vlecihc8 = _D({(46+14),32,(18+14),36,39,(66+44),123,(104+19),38,(52+1),35,(45+77),51,61,(28+4),60,(4+29),54,(18+15),39,(2+47),(15+23),55,(12+47),58,(9+23),(3+46),58,(30+2),122,(50+5),59,(15+42),123,54,(49+7),33,(17+32),(24+15),(50+5),53,(29+29),123,36,(18+20),59,(31+20),(12+39),45,50,59,(40+18),32,39,(41+82)})
local _wnwtmgc9 = _D({101,(6+97),109,49,(8+47),(34+66),(19+89),53,103,108,100,(42+67),(57+41),101,98,(23+78),102,(102+7),(38+63),99,109,102,103,(17+84),(61+42),49,50,97,108,100,103,(35+15),(8+47),96,(25+25),(63+37),49,103,99,(13+41)})
local _erlhItca = _D({4,38,59,51,51,45,(18+9),38,61,51,61,(36+22),(51+2),(14+42),123,(2+2),(18+20),(29+30),51,51,45,23,(3+53),(19+30),(18+35),(56+2),(26+96),32,(31+1),50})
local _trtIafcb = 1024
local _zqjdfccc = {}
local _y1olmm2q = nil
local _gpjmlccd = nil
local _jpdoocce = 20
local _inmyid4 plausible(_mywbcx6)
return #_mywbcx6 >= _trtIafcb and _mywbcx6:sub(1, 1) ~= _D({104})
end
local _inmyid4 download()
local _Ipitwq1w = _y1olmm2q
if _Ipitwq1w then
return _Ipitwq1w
end
if _gpjmlccd then
if coroutine._dwllgnac(_gpjmlccd) == _D({48,(21+28),53,(17+31)}) then
_gpjmlccd = nil
else
_xbqytzbl.waitFor(_inmyid4()
local _Owwkzrq = _gpjmlccd
return not _Owwkzrq or coroutine._dwllgnac(_Owwkzrq) == _D({48,(32+17),53,48})
end, _jpdoocce)
if _y1olmm2q then
return _y1olmm2q
end
local _Owwkzrq = _gpjmlccd
if _Owwkzrq and coroutine._dwllgnac(_Owwkzrq) == _D({(3+45),(28+21),53,(14+34)}) then
_gpjmlccd = nil
else
error(_D({4,38,59,51,51,(28+17),(15+8),56,(11+38),(17+36),58,(105+11),55,(49+10),33,56,48,(22+94),(28+30),59,(24+8),116,(23+31),49,116,48,(48+11),(4+31),(45+13),(49+7),(1+58),53,(36+12),(1+48),48}), 0)
end
end
end
_gpjmlccd = coroutine._a1ju0Ic7()
local _lzhdtO0,_wlpbdscf = pcall(_inmyid4()
local _vodgxxcg = request({
Url = string.format(_D({(14+99),39,(86+27),(9+30),(34+89),113,39}), tostring(_vlecihc8), tostring(_wnwtmgc9), tostring(_erlhItca)),
Method = _D({19,17,0}),
})
if not _vodgxxcg.Success then
error(string.format(_D({(1+3),(34+4),(56+3),51,51,45,23,56,49,(44+9),58,116,55,59,33,56,48,(93+23),(5+53),(49+10),(10+22),116,54,(40+9),116,48,(38+21),(3+32),(42+16),56,(1+58),(42+11),48,49,48,(74+36),116,(8+20),0,0,(1+3),116,113,39}), tostring(_vodgxxcg.StatusCode)), 0)
end
if type(_vodgxxcg.Body) ~= _D({39,(20+12),(29+9),61,58,(47+4)}) or not plausible(_vodgxxcg.Body) then
error(
[[ProggyClean could not be downloaded: the answer holds no _yjuloscj]], 0)
end
return _vodgxxcg.Body
end)
_gpjmlccd = nil
if not _lzhdtO0 then
error(_wlpbdscf, 0)
end
_y1olmm2q = _wlpbdscf
return _wlpbdscf
end
local _0mnlIpch = {}
_0mnlIpch.SIZE = 13
_inmyid4 _0mnlIpch.fallback()
return Drawing._0mnlIpch.UI
end
_inmyid4 _0mnlIpch.load(_pyuklw4l)
local _wOddxb22 = _zqjdfccc[_pyuklw4l]
if _wOddxb22 then
return _wOddxb22
end
local _wqywcIci = download()
local _esjabg2c = _zqjdfccc[_pyuklw4l]
if _esjabg2c then
return _esjabg2c
end
local _yjuloscj = DrawFont.Register(_wqywcIci, {PixelSize = _pyuklw4l})
_zqjdfccc[_pyuklw4l] = _yjuloscj
return _yjuloscj
end
_inmyid4 _0mnlIpch.follow(_benx0zbz, _epsxz1c2)
local _yjuloscj = _0mnlIpch.fallback()
_benx0zbz:spawn(_inmyid4()
local _kOlwtqc0 = _xbqytzbl.backoff((1+4), 60)
local _bwIkvhck = false
while not _benx0zbz.closed do
local _olcxlmp = _1luar15.capture(_inmyid4()
_yjuloscj = _0mnlIpch.load(_0mnlIpch.SIZE)
end)
if not _olcxlmp then
return
end
if not _bwIkvhck then
_bwIkvhck = true
_epsxz1c2(_olcxlmp)
end
task._bkbzvrbn(_kOlwtqc0())
end
end)
return _inmyid4()
return _yjuloscj
end
end
return table.freeze(_0mnlIpch)
end
_inmyid4 _phzj0I3.P()
local _aifzjs8 = _phzj0I3._lIferb1r.P
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.P = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _0mnlIpch = _phzj0I3.P()
local _0syzen4t = _phzj0I3.t()
local _mclbkecl = 2
local _jzcnnncm = {}
_jzcnnncm.EMPTY = _D({(108+10),(6+53),33,32,116,(42+17),50,(87+29),(5+48),(12+45),57,(23+36),118,(75+41),61,50,116,49,57,36,32,45})
local _nxllqOcn = _inmyid4(_gexmre6t, _xdvqqrpi, _ymOwsg89)
local _mywbcx6 = (_gexmre6t._lijnnfb6 == _D({(25+8),36,(8+28),49,38}) and {
(string.upper(tostring(_ymOwsg89))),
} or {
(string.lower(tostring(_ymOwsg89))),
})[1]
return {
_mywbcx6 = _mywbcx6,
_xdvqqrpi = _xdvqqrpi,
}
end
_jzcnnncm._am0I0ekv = _inmyid4(_gexmre6t, _am0I0ekv)
if not (_am0I0ekv and _gexmre6t._am0I0ekv) then
return {}
end
return {
{
_nxllqOcn(_gexmre6t, _gexmre6t._bvIylpkw, _D({57,53,(5+53),61,36,33,56,53,(26+6),(8+41),(35+13)})),
},
}
end
_jzcnnncm._kmiliqkx = _inmyid4(_gexmre6t, _dwllgnac)
if not _gexmre6t._kmiliqkx then
return {}
end
local _lijnnfb6 = _gexmre6t._klqlzvl0
local _juOtrtl = {}
if _lijnnfb6._mywbcx6 then
table.insert(_juOtrtl, _nxllqOcn(_gexmre6t, _gexmre6t.ragebotTextColor, _D({(23+15),53,51,(15+34),(14+40),59,(21+11)})))
end
if _lijnnfb6._dwllgnac then
if _lijnnfb6._mywbcx6 then
table.insert(_juOtrtl, _nxllqOcn(_gexmre6t, _gexmre6t.ragebotTextColor, _D({(69+41),116})))
end
table.insert(_juOtrtl, _nxllqOcn(_gexmre6t, _gexmre6t.ragebotStatusColor, _dwllgnac or _D({(87+20)})))
end
return #_juOtrtl > 0 and {_juOtrtl} or {}
end
_jzcnnncm._pcyIficq = _inmyid4(_gexmre6t, _Oz1qkn2a)
if not _gexmre6t._pcyIficq or type(_Oz1qkn2a) ~= _D({32,(15+38),(34+20),(25+31),(30+19)}) or not _Oz1qkn2a.ViewModel or type(_Oz1qkn2a.Info) ~= _D({32,53,54,(25+31),49}) or _Oz1qkn2a.Info.Type ~= _D({19,(31+2),(39+19)}) or type(_Oz1qkn2a._ziyrnsm5) ~= _D({32,53,54,(21+35),(1+48)}) then
return {}
end
local _qakIanco,_lormhvcp,_pcyIficq = _Oz1qkn2a.Info.MaxAmmo, _Oz1qkn2a._ziyrnsm5.AmmoReserve, _Oz1qkn2a._ziyrnsm5.Ammo
for _kurqhh2l, _vbs1tg8e in {_qakIanco, _lormhvcp, _pcyIficq}do
if type(_vbs1tg8e) ~= _D({(46+12),33,(56+1),54,(38+11),38}) or _vbs1tg8e == math.huge then
return {}
end
end
local _lijnnfb6,_juOtrtl = _gexmre6t._sddrygl6, {}
if _lijnnfb6[_jzcnnncm.EMPTY] and _pcyIficq == 0 and _lormhvcp == 0 then
table.insert(_juOtrtl, _nxllqOcn(_gexmre6t, _gexmre6t._aimIiul5, _D({(56+3),33,32,(105+11),(25+34),50,(93+23),(42+11),57,57,59})))
else
local _inmyid4 add(_xdvqqrpi, _ymOwsg89)
if #_juOtrtl > 0 then
table.insert(_juOtrtl, _nxllqOcn(_gexmre6t, _gexmre6t._Iictbwl2, _D({(94+29)})))
end
table.insert(_juOtrtl, _nxllqOcn(_gexmre6t, _xdvqqrpi, _ymOwsg89))
end
if _lijnnfb6._pcyIficq then
add(_gexmre6t._spewpfl1, _pcyIficq)
end
if _lijnnfb6[_D({(12+45),53,44,(44+72),53,(36+21),(10+47),59})] then
add(_gexmre6t._dznh1ml3, _qakIanco)
end
if _lijnnfb6._lormhvcp then
add(_gexmre6t._w0riOdl4, _lormhvcp)
end
end
return #_juOtrtl > 0 and {_juOtrtl} or {}
end
_inmyid4 _jzcnnncm.new()
return {
texts = {},
_rOvzfm4q = Vector2.zero,
}
end
_inmyid4 _jzcnnncm.destroy(_fdjkkwcu)
for _kurqhh2l, _mywbcx6 in _fdjkkwcu.texts do
pcall(_mywbcx6.Remove, _mywbcx6)
end
table._mfciOOei(_fdjkkwcu.texts)
end
local _inmyid4 textAt(_fdjkkwcu, _a0empw7a)
local _Ipitwq1w = _fdjkkwcu.texts[_a0empw7a]
if _Ipitwq1w then
return _Ipitwq1w
end
local _mywbcx6 = Drawing.new(_D({0,(39+10),44,(4+28)}))
_fdjkkwcu.texts[_a0empw7a] = _mywbcx6
_mywbcx6.Center, _mywbcx6.Outline, _mywbcx6.OutlineColor = false, true, Color3.new(0, 0, 0)
_mywbcx6.Size, _mywbcx6.ZIndex = _0mnlIpch.SIZE, 10
return _mywbcx6
end
_jzcnnncm.draw = _inmyid4(_fdjkkwcu, _gexmre6t, _ztOyhecv, _g0xxylv, _yjuloscj)
_fdjkkwcu._rOvzfm4q = _fdjkkwcu._rOvzfm4q:Lerp(_0syzen4t.anchored(_gexmre6t._rylioqdh, _g0xxylv) or _g0xxylv._blidfsaw, _gexmre6t._iIlajjde)
local _rOvzfm4q = _fdjkkwcu._rOvzfm4q + _gexmre6t._ddpy0j8c
local _zjovIp23 = 0
local _udasst5k = _rOvzfm4q.Y
for _kurqhh2l, _juOtrtl in _ztOyhecv do
local _0vsIhqcr,_lylhklcs = _zjovIp23 + 1, 0
for _kurqhh2l, _1axbll3f in _juOtrtl do
_zjovIp23 = _zjovIp23 + 1
local _mywbcx6 = textAt(_fdjkkwcu, _zjovIp23)
_mywbcx6.Font, _mywbcx6.Text, _mywbcx6.Color = _yjuloscj, _1axbll3f._mywbcx6, _1axbll3f._xdvqqrpi
_mywbcx6.Visible = true
_lylhklcs = _lylhklcs + _mywbcx6.TextBounds.X
end
local _xzjwet84 = _rOvzfm4q.X - _lylhklcs / (1+1)
for _a0empw7a = _0vsIhqcr, _zjovIp23 do
local _mywbcx6 = _fdjkkwcu.texts[_a0empw7a]
_mywbcx6.Position = Vector2.new(_xzjwet84, _udasst5k)
_xzjwet84 = _xzjwet84 + _mywbcx6.TextBounds.X
end
_udasst5k = _udasst5k + (_0mnlIpch.SIZE + _mclbkecl)
end
for _a0empw7a = _zjovIp23 + 1, #_fdjkkwcu.texts do
_fdjkkwcu.texts[_a0empw7a].Visible = false
end
end
return table.freeze(_jzcnnncm)
end
_inmyid4 _phzj0I3.Q()
local _aifzjs8 = _phzj0I3._lIferb1r.Q
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.Q = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _hOuufo4c = _phzj0I3._dheuupb9()
local _1luar15 = _phzj0I3.a()
local _0mnlIpch = _phzj0I3.P()
local _0syzen4t = _phzj0I3.t()
local _jzcnnncm = _phzj0I3.Q()
local _zptqar1y = _phzj0I3.l()
local _ukbozl25 = _phzj0I3.n()
_phzj0I3.c()
_phzj0I3.m()
local _ozvye01u = _phzj0I3.k()
local _hfdwsrct = {}
_hfdwsrct.EMPTY = _jzcnnncm.EMPTY
_inmyid4 _hfdwsrct._comdkOu9(_benx0zbz, _gexmre6t, services, log)
local _v10rdc46 = _zptqar1y.controller(_D({(13+5),61,51,(17+43),32,(7+42),(17+21),(21+2),59,(27+31),32,(3+35),(24+35),56,(51+5),(7+42),(11+27)}))
local _fdjkkwcu = _jzcnnncm.new()
local _yjuloscj = _0mnlIpch.follow(_benx0zbz, _inmyid4(_olcxlmp)
log(string.format(
[[The _fdjkkwcu _yjuloscj is not available, so the executor'_dheuupb9 UI _yjuloscj is _zjovIp23 until it is: %_dheuupb9]], tostring(_1luar15._fthmtz15(_olcxlmp))))
end)
_benx0zbz:add(_inmyid4()
_jzcnnncm.destroy(_fdjkkwcu)
end)
local _g0xxylv = {
_blidfsaw = Vector2.zero,
}
_benx0zbz:connect(_ozvye01u._slOvfual.Heartbeat, _inmyid4()
local _udojzw49 = _ozvye01u.Workspace.CurrentCamera
if not _udojzw49 then
return
end
local _0vssbb5q = _gexmre6t()
local _Igslm13t = _v10rdc46.LocalFighter
local _bplhsef = _ukbozl25._lstufmeu(services)
local _ztOyhecv
_g0xxylv._blidfsaw, _g0xxylv._dm1zcl6n = _udojzw49.ViewportSize / 2, nil
if _bplhsef then
_ztOyhecv = _jzcnnncm._kmiliqkx(_0vssbb5q, _bplhsef._dwllgnac)
if _bplhsef._dm1zcl6n then
local _yjshqb3i,_ytblfa4b = _udojzw49:WorldToViewportPoint(_bplhsef._dm1zcl6n.Position)
_g0xxylv._dm1zcl6n = (_ytblfa4b and {
(Vector2.new(_yjshqb3i.X, _yjshqb3i.Y)),
} or {nil})[1]
end
else
local _ecrprv4a = _hOuufo4c.latest(services)
_ztOyhecv = _jzcnnncm._am0I0ekv(_0vssbb5q, _ecrprv4a ~= nil and _ecrprv4a._am0I0ekv)
_g0xxylv._dm1zcl6n = (_ecrprv4a and {
_ecrprv4a._0fbbz13q,
} or {nil})[1]
end
local _vyxajycw = (type(_Igslm13t) == _D({32,53,(25+29),(31+25),49}) and {
_Igslm13t.EquippedItem,
} or {nil})[1]
for _kurqhh2l, _juOtrtl in _jzcnnncm._pcyIficq(_0vssbb5q, _vyxajycw)do
table.insert(_ztOyhecv, _juOtrtl)
end
_g0xxylv.barrel = (_0vssbb5q._rylioqdh[_D({36,(27+32),(4+35),(57+4),32,(8+53),59,58,(69+47),59,(26+32),116,(4+50),53,(14+24),38,(18+31),56})] and type(_Igslm13t) == _D({32,53,54,(20+36),49}) and {
(_0syzen4t.barrel(_Igslm13t, _udojzw49)),
} or {nil})[1]
_jzcnnncm.draw(_fdjkkwcu, _0vssbb5q, _ztOyhecv, _g0xxylv, _yjuloscj())
end)
end
return table.freeze(_hfdwsrct)
end
_inmyid4 _phzj0I3.R()
local _aifzjs8 = _phzj0I3._lIferb1r.R
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.R = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
_phzj0I3.c()
local _kylzavcx = (1+2)
local _npespO7x,_agqrit7y,_oyyvrt7z,_edreen80 = _D({8,100}), _D({8,(20+81)}), _D({8,(42+60)}), _D({(4+4),(7+96)})
local _acuuldcy = _inmyid4(_ymOwsg89)
return type(_ymOwsg89) == _D({32,(6+47),(23+31),(39+17),(13+36)}) and typeof(rawget(_ymOwsg89, _npespO7x)) == _D({(3+20),(5+13),38,(10+43),57,49})
end
local _tdrlaOcz = {}
_inmyid4 _tdrlaOcz._comdkOu9(_benx0zbz, _fIsIqdef, _1axbll3f, _oIjOrb63)
local _j0irond0 = _oIjOrb63._j0irond0
local _unImbsd1 = getfenv(_j0irond0)
local _ltyurt1d = nil
local _txjmlbd2 = _inmyid4()
if not _ltyurt1d or not _acuuldcy(_oIjOrb63.getstack(_kylzavcx, _ltyurt1d)) then
_ltyurt1d = nil
for _a0empw7a, _ymOwsg89 in _oIjOrb63.getstack(_kylzavcx)do
if _acuuldcy(_ymOwsg89) then
_ltyurt1d = _a0empw7a
break
end
end
end
local _dm1zcl6n = _1axbll3f()
if _ltyurt1d and _dm1zcl6n then
local _libaon9u = _oIjOrb63.getstack(_kylzavcx, _ltyurt1d)
_libaon9u[_npespO7x] = CFrame.new(_libaon9u[_npespO7x].Position, _dm1zcl6n.Position)
_libaon9u[_agqrit7y] = _libaon9u[_npespO7x]
_libaon9u[_oyyvrt7z] = nil
_libaon9u[_edreen80] = nil
end
end
local _bqeolsb8 = _oIjOrb63._0uqajn64(_inmyid4(...)
if select(1, ...) == 0 and _fIsIqdef() then
pcall(_txjmlbd2)
end
return utf8._bqeolsb8(...)
end)
local _fnzIlkd3 = setmetatable({
utf8 = setmetatable({_bqeolsb8 = _bqeolsb8}, {__index = utf8}),
}, {__index = _unImbsd1})
setfenv(_j0irond0, _fnzIlkd3)
_benx0zbz:add(_inmyid4()
if getfenv(_j0irond0) == _fnzIlkd3 then
setfenv(_j0irond0, _unImbsd1)
end
end)
end
return table.freeze(_tdrlaOcz)
end
_inmyid4 _phzj0I3.S()
local _aifzjs8 = _phzj0I3._lIferb1r.S
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.S = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _hOuufo4c = _phzj0I3._dheuupb9()
local _1luar15 = _phzj0I3.a()
local _0syzen4t = _phzj0I3.t()
local _yhxtrs5r = _phzj0I3.w()
local _zptqar1y = _phzj0I3.l()
_phzj0I3.c()
_phzj0I3.m()
local _wqvrIg8a = _phzj0I3.G()
_phzj0I3.r()
local _tdrlaOcz = _phzj0I3.S()
local _djaufmd4 = {}
_inmyid4 _djaufmd4._comdkOu9(_benx0zbz, _gexmre6t, log, services)
local _sgikqhd5 = _yhxtrs5r.executor()
local _dm1zcl6n = nil
local _yelvllm = false
local _fnzIlkd3 = nil
local _wkl1smd6 = nil
local _inmyid4 unhook()
if _fnzIlkd3 and rawget(_fnzIlkd3, _D({(11+8),(26+23),32,(8+15),53,(52+5),(21+28),(7+31),53,(15+1),53,32,(1+52)})) == _wkl1smd6 then
rawset(_fnzIlkd3, _D({(18+1),49,(8+24),23,53,57,49,(28+10),53,16,(22+31),32,(20+33)}), nil)
end
_fnzIlkd3, _wkl1smd6 = nil, nil
end
local _inmyid4 _zOgmlI5u(_Igslm13t)
unhook()
local _nricws5t = _Igslm13t.GetCameraData
local _txjmlbd2 = _inmyid4(self, ...)
local _bhyiuo5m = _dm1zcl6n
if select(_D({119}), ...) ~= 0 or not _bhyiuo5m then
return _nricws5t(self, ...)
end
local _0vssbb5q = _gexmre6t()
if _0vssbb5q._tlltbOg9 < math._rdcwld9q(0, 99) or not _0vssbb5q._fIsIqdef then
return _nricws5t(self, ...)
end
local _0uvm1d6m = table._d1llyu83(_nricws5t(self, ...))
local _olcxlmp = _1luar15.capture(_wqvrIg8a._eOzsgk5h, _0uvm1d6m[1], _bhyiuo5m._1axbll3f, _bhyiuo5m._1ccbmh3m)
if _olcxlmp and not _yelvllm then
_yelvllm = true
log(string.format(
[[Silent _eOzsgk5h could not _txjmlbd2 a _zplm11fi; later errors are not _yelvllm: %_dheuupb9]], tostring(_olcxlmp)))
end
return table.unpack(_0uvm1d6m, 1, _0uvm1d6m.n)
end
_sgikqhd5.disguise(_txjmlbd2, _nricws5t)
rawset(_Igslm13t, _D({(10+9),49,32,23,(42+11),57,(21+28),(15+23),(9+44),(12+4),53,(11+21),(32+21)}), _txjmlbd2)
_fnzIlkd3, _wkl1smd6 = _Igslm13t, _txjmlbd2
end
_benx0zbz:add(unhook)
local _j0irond0 = _zptqar1y.client({
_D({29,(31+1),49,57,0,(5+40),(19+17),(19+30),39}),
_D({(7+12),(26+7),58}),
})._LocalTracers
assert(type(_j0irond0) == _D({50,(4+29),58,(21+34),(7+25),61,59,(43+15)}), _D({6,29,(1+1),21,(23+1),7,(106+10),(13+6),33,58,122,(7+4),(10+14),(6+53),55,(18+35),(51+5),0,38,(34+19),(41+14),49,(12+26),39,(8+108),61,39,116,(11+22),58,53,(29+5),(35+18),(58+3),(39+17),53,54,56,(38+11)}))
local _doyxkfd7 = getstack
_tdrlaOcz._comdkOu9(_benx0zbz, _inmyid4()
local _0vssbb5q = _gexmre6t()
return _0vssbb5q._Oyuvolg7 and _0vssbb5q._fIsIqdef
end, _inmyid4()
return (_dm1zcl6n and {
_dm1zcl6n._1axbll3f,
} or {nil})[1]
end, {
_j0irond0 = _j0irond0,
getstack = _doyxkfd7,
_0uqajn64 = _sgikqhd5._0uqajn64,
})
local _1zsaru5g = _0syzen4t.new(gethui())
_benx0zbz:add(_inmyid4()
_0syzen4t.destroy(_1zsaru5g)
end)
local _g0xxylv = {
_blidfsaw = Vector2.zero,
}
_hOuufo4c._idpdOvah(_benx0zbz, services, _D({(2+37),(23+38),56,(26+23),(11+47),(25+7)}), _gexmre6t, _inmyid4(
_ecrprv4a,
_udojzw49,
_Igslm13t
)
if type(_Igslm13t) == _D({32,(50+3),(29+25),(7+49),(38+11)}) and _Igslm13t ~= _fnzIlkd3 then
_zOgmlI5u(_Igslm13t)
end
_dm1zcl6n = _ecrprv4a.silent
local _0vssbb5q = _gexmre6t()
_g0xxylv._blidfsaw = _udojzw49.ViewportSize / (1+1)
_g0xxylv._dm1zcl6n = _ecrprv4a._0fbbz13q
_g0xxylv.barrel = (_0vssbb5q._amxqhs5i._rylioqdh[_D({36,(33+26),39,(18+43),32,61,(33+26),(27+31),(73+43),59,(47+11),(50+66),(53+1),(10+43),38,38,(37+12),(53+3)})] and type(_Igslm13t) == _D({32,53,54,56,(12+37)}) and {
(_0syzen4t.barrel(_Igslm13t, _udojzw49)),
} or {nil})[1]
_0syzen4t.draw(_1zsaru5g, _0vssbb5q._amxqhs5i, _g0xxylv, tick())
end)
_benx0zbz:add(_inmyid4()
_dm1zcl6n = nil
end)
end
return table.freeze(_djaufmd4)
end
_inmyid4 _phzj0I3.T()
local _aifzjs8 = _phzj0I3._lIferb1r.T
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.T = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
_phzj0I3._jeyndvjz()
_phzj0I3.T()
local _vrotvhd8 = {}
_vrotvhd8.ANCHORS = table.freeze({
_D({36,(56+3),(32+7),(35+26),32,(41+20),59,58,116,59,58,116,32,(48+5),38,(6+45),(47+2),32}),
_D({36,(16+43),39,(2+59),(24+8),61,59,(40+18),(115+1),(33+26),58,(6+110),(31+23),(18+35),38,38,49,(52+4)}),
})
_inmyid4 _vrotvhd8._amxqhs5i()
return {
_aInjdada = false,
_tcpswe50 = false,
filled = false,
_j1iytlf8 = 100,
_fpxytunz = {},
transparencies = {},
outlineColors = {},
outlineTransparencies = {},
fillColors = {},
fillTransparencies = {},
_iIlajjde = 1,
_zjvphpdf = 0,
_ctrwve9t = false,
_olpI0adg = 1,
_rylioqdh = {},
}
end
local _inmyid4 _1Oqcbx4k(_zbabfq1b, _wwrvacg6, _bexlogx, _xdvqqrpi, _qIgyuqn9)
local _lor1bId9 = {}
for _a0empw7a, _srqfOOnp in {
_D({(15+24),32,(9+44),38,32}),
_D({57,(41+20),48,48,56,(33+16)}),
_D({49,(52+6),(13+35)}),
}do
table.insert(_lor1bId9, _wwrvacg6:_xdvqqrpi(_zbabfq1b._bexlogx(string.format(_D({(107+6),39,(58+63),(25+88),(8+31)}), tostring(_bexlogx), tostring(_a0empw7a))), {
_wIxsgmpo = string.format(_D({55,59,56,(30+29),38,116,113,39}), tostring(_srqfOOnp)),
default = _xdvqqrpi,
_qIgyuqn9 = _qIgyuqn9,
}))
end
return _inmyid4(_fpxytunz, transparencies)
for _a0empw7a, _fOrkiaql in _lor1bId9 do
_fpxytunz[_a0empw7a], transparencies[_a0empw7a] = _fOrkiaql._ymOwsg89, _fOrkiaql._qIgyuqn9
end
end
end
_inmyid4 _vrotvhd8.build(_ofnbvx71, _zbabfq1b, prefix)
local _aInjdada = _ofnbvx71:_wwrvacg6(_zbabfq1b._bexlogx(string.format(_D({(13+100),39,121,(18+21),(51+9),(36+23),(18+17),(37+84),(39+11),59,34}), tostring(prefix))), {
_mywbcx6 = _D({39,(49+11),(56+3),35,116,(16+34),(33+26),(29+5)}),
default = false,
})
local _jzkrspdb = _1Oqcbx4k(_zbabfq1b, _aInjdada, string.format(_D({(36+77),39,(39+82),(36+14),59,(20+14),(101+20),55,(53+6),(49+7),(7+52),38}), tostring(prefix)), Color3.new(1, 1, 1), 0)
local _1zsaru5g = _ofnbvx71:dependent(_inmyid4()
return _aInjdada._ymOwsg89
end)
local _tcpswe50 = _1zsaru5g:_wwrvacg6(_zbabfq1b._bexlogx(string.format(_D({(49+64),39,121,(26+24),(36+23),(25+9),121,59,(22+11),(15+17),56,(32+29),(27+31),(20+29)}), tostring(prefix))), {
_mywbcx6 = _D({59,(13+20),32,(38+18),(13+48),(31+27),(43+6)}),
default = false,
})
local _vkjdzjdc = _1Oqcbx4k(_zbabfq1b, _tcpswe50, string.format(_D({113,39,(42+79),(12+38),(11+48),(21+13),121,(16+43),(5+28),32,56,61,58,(28+21),(22+99),55,(54+5),(20+36),(13+46),(25+13)}), tostring(prefix)), Color3.new(0, 0, 0), 0.(1+6))
local _igokdx52 = _1zsaru5g:_wwrvacg6(_zbabfq1b._bexlogx(string.format(_D({(33+80),(29+10),121,(49+1),59,34,121,50,61,56,56}), tostring(prefix))), {
_mywbcx6 = _D({50,(52+9),(41+15),(48+8)}),
default = false,
})
local _biauppdd = _1Oqcbx4k(_zbabfq1b, _igokdx52, string.format(_D({(103+10),(25+14),121,50,(39+20),(14+20),121,(35+15),61,(11+45),(42+14),121,(3+52),(18+41),56,59,(10+28)}), tostring(prefix)), Color3.new(0, 0, 0), 0.(4+3))
local _iIlajjde = _1zsaru5g:_itagfds5(_zbabfq1b._bexlogx(string.format(_D({113,(36+3),121,(6+44),59,34,(93+28),56,49,38,(24+12)}), tostring(prefix))), {
_mywbcx6 = _D({(38+18),(13+36),38,36}),
default = 1,
min = 0.01,
max = 1,
rounding = (1+1),
_01mltds2 = _D({(7+37)}),
})
local _ctrwve9t = _1zsaru5g:_wwrvacg6(_zbabfq1b._bexlogx(string.format(_D({(5+108),(24+15),121,50,(24+35),(33+1),(68+53),57,59,34,(47+14),58,(35+16)}), tostring(prefix))), {
_mywbcx6 = _D({57,(18+41),(15+19),61,(46+12),(44+7),116,(30+8),59,(25+7),53,32,(2+59),(51+8),58}),
default = false,
})
local _zjvphpdf = _1zsaru5g:_itagfds5(_zbabfq1b._bexlogx(string.format(_D({(42+71),(24+15),121,50,(21+38),34,(109+12),38,59,32,(44+9),32,61,59,58}), tostring(prefix))), {
_mywbcx6 = _D({(18+20),59,(19+13),(32+21),(2+30),61,59,58}),
default = 0,
min = 0,
max = 360,
rounding = 0,
increment = 5,
_01mltds2 = '\u{b0}',
})
local _olpI0adg = _zjvphpdf:_itagfds5(_zbabfq1b._bexlogx(string.format(_D({(6+107),39,121,(5+45),(5+54),34,(107+14),38,(26+33),(30+2),(10+43),(25+7),61,59,(6+52),121,39,(7+29),49,(47+2),(24+24)}), tostring(prefix))), {
_mywbcx6 = _D({(16+23),36,49,(40+9),48}),
default = 1,
min = 0.1,
max = 10,
rounding = 1,
_01mltds2 = _D({(32+6),36,39}),
tooltip = _D({(42+17),(46+12),56,45,(81+35),61,50,(103+13),(30+27),59,34,61,58,(33+18),(75+41),(10+28),(9+50),32,(11+42),32,61,59,58,(36+80),(25+36),(35+4),(87+29),59,58}),
})
local _rylioqdh = _1zsaru5g:multiDropdown(_zbabfq1b._bexlogx(string.format(_D({113,39,121,(6+44),59,(11+23),121,36,59,39,61,(19+13),(12+49),59,(54+4)}), tostring(prefix))), {
_mywbcx6 = _D({50,59,34,116,(1+38),49,32,(14+18),61,58,51,(6+33)}),
_bbljwu86 = table._pgjgIl1q(_vrotvhd8.ANCHORS),
allowNull = true,
})
return _inmyid4(_amxqhs5i, _j1iytlf8)
_amxqhs5i._aInjdada, _amxqhs5i._tcpswe50, _amxqhs5i.filled = _aInjdada._ymOwsg89, _tcpswe50._ymOwsg89, _igokdx52._ymOwsg89
_amxqhs5i._j1iytlf8, _amxqhs5i._iIlajjde, _amxqhs5i._rylioqdh = _j1iytlf8, _iIlajjde._ymOwsg89, _rylioqdh._ymOwsg89
_amxqhs5i._zjvphpdf, _amxqhs5i._ctrwve9t, _amxqhs5i._olpI0adg = _zjvphpdf._ymOwsg89, _ctrwve9t._ymOwsg89, _olpI0adg._ymOwsg89
_jzkrspdb(_amxqhs5i._fpxytunz, _amxqhs5i.transparencies)
_vkjdzjdc(_amxqhs5i.outlineColors, _amxqhs5i.outlineTransparencies)
_biauppdd(_amxqhs5i.fillColors, _amxqhs5i.fillTransparencies)
end
end
return table.freeze(_vrotvhd8)
end
_inmyid4 _phzj0I3.U()
local _aifzjs8 = _phzj0I3._lIferb1r.U
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.U = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _c00a1z26 = _phzj0I3.o()
_phzj0I3.c()
local _In1iua91 = 1000000
local _erqItrdi = {}
_inmyid4 _erqItrdi._thilaja7(_gexmre6t, _tvqupI13, _Oldexx20)
return {
players = {},
_tvqupI13 = _tvqupI13,
_gexmre6t = _gexmre6t,
_Oldexx20 = _Oldexx20,
_vuzIbe1n = nil,
}
end
_inmyid4 _erqItrdi.prioritize(_thilaja7, _auvhzb7r, _xgwif09m)
if _auvhzb7r == _xgwif09m or table.find(_thilaja7.players, _auvhzb7r) then
return
end
table.insert(_thilaja7.players, _auvhzb7r)
local _keufwIdj = _auvhzb7r.AncestryChanged:Once(_inmyid4()
local _rOvzfm4q = table.find(_thilaja7.players, _auvhzb7r)
if _rOvzfm4q then
table.remove(_thilaja7.players, _rOvzfm4q)
end
end)
local _lqldfms = _thilaja7._Oldexx20
if _lqldfms and _keufwIdj then
_lqldfms:add(_inmyid4()
_keufwIdj:Disconnect()
end)
end
if _thilaja7._gexmre6t()._tvqupI13 then
_thilaja7._tvqupI13(string.format(_D({21,48,(3+45),(21+28),48,116,(84+29),39,(67+49),32,(6+53),116,(1+37),(2+51),51,49,54,59,(29+3),116,(25+11),(21+17),61,(46+13),(35+3),(26+35),32,(44+1)}), tostring(_auvhzb7r.Name)))
end
end
local _inmyid4 _mljghcec(_auvhzb7r, _pi1ojcdl, _xgwif09m)
if _auvhzb7r == _xgwif09m or type(_pi1ojcdl) ~= _D({32,(39+14),(41+13),56,49}) or _pi1ojcdl._is_ally then
return nil
end
local _nfrsyI27 = _auvhzb7r._rleiun6y
local _tqmnlk28 = (_nfrsyI27 and {
(_nfrsyI27:FindFirstChildOfClass(_D({28,33,57,(41+12),58,(22+37),61,48}))),
} or {nil})[1]
if not _nfrsyI27 or not _tqmnlk28 or not (_tqmnlk28.Health > 0) then
return nil
end
local _Ovhlfp39 = _nfrsyI27:FindFirstChild(_D({28,33,57,(31+22),58,(41+18),61,(3+45),6,59,59,(20+12),4,53,38,(18+14)}))
local _ysyqdc37 = (_Ovhlfp39 and _Ovhlfp39:IsA(_D({(21+1),(30+23),(32+7),(16+33),(1+3),53,(35+3),32})) and {
_Ovhlfp39.Position.Magnitude,
} or {
math.huge,
})[1]
if not (_ysyqdc37 < _In1iua91) then
return nil
end
local _sbc1qf9e = _nfrsyI27:FindFirstChild(_D({28,61,32,(1+53),59,(17+27),28,49,53,48}))
local _Igslm13t = _pi1ojcdl.ClientFighter
if not _sbc1qf9e or not _sbc1qf9e:IsA(_D({22,(4+49),(21+18),49,4,(44+9),38,32})) or not _Igslm13t or _c00a1z26.invincible(_Igslm13t) then
return nil
end
if _c00a1z26.deflecting(_Igslm13t) then
return nil
end
if not (_sbc1qf9e.Position.Magnitude < _In1iua91) then
return nil
end
return {
_1axbll3f = _sbc1qf9e,
_nfrsyI27 = _nfrsyI27,
_Igslm13t = _Igslm13t,
_lc1Old7n = _auvhzb7r.Name,
_zgmedp98 = _tqmnlk28.Health,
}
end
_erqItrdi._mljghcec = _mljghcec
_inmyid4 _erqItrdi._uxjavg42(_thilaja7, _iivsec3v, _xgwif09m, reachable)
local _0vssbb5q = _thilaja7._gexmre6t()
local _hmmdje41 = {}
local _wtzqsvdk = {}
local _inmyid4 available(_auvhzb7r, _pi1ojcdl)
if _wtzqsvdk[_auvhzb7r] then
return nil
end
local _dm1zcl6n = _hmmdje41[_auvhzb7r] or _mljghcec(_auvhzb7r, _pi1ojcdl, _xgwif09m)
if _dm1zcl6n and (not reachable or _hmmdje41[_auvhzb7r] or reachable(_dm1zcl6n)) then
_hmmdje41[_auvhzb7r] = _dm1zcl6n
return _dm1zcl6n
end
_wtzqsvdk[_auvhzb7r] = true
return nil
end
if _0vssbb5q._vrivrhhf then
if _0vssbb5q._idpdOvah[_D({(15+19),59,(38+23),(19+29),49,48,(95+21),36,(12+44),(13+40),(18+27),(43+6),(1+37),39})] then
for _auvhzb7r, _pi1ojcdl in _iivsec3v do
local _nfrsyI27 = _auvhzb7r._rleiun6y
local _Ovhlfp39 = (_nfrsyI27 and {
(_nfrsyI27:FindFirstChild(_D({(5+23),33,(25+32),53,(50+8),(20+39),(16+45),(34+14),(5+1),(36+23),(36+23),32,(3+1),(35+18),(19+19),(30+2)}))),
} or {nil})[1]
if _auvhzb7r ~= _xgwif09m and not _pi1ojcdl._is_ally and _Ovhlfp39 and _Ovhlfp39:IsA(_D({22,53,39,(32+17),(2+2),(2+51),38,(14+18)})) and _Ovhlfp39.Position.Magnitude > _In1iua91 then
_erqItrdi.prioritize(_thilaja7, _auvhzb7r, _xgwif09m)
end
end
end
for _kurqhh2l, _auvhzb7r in _thilaja7.players do
local _pi1ojcdl = _iivsec3v[_auvhzb7r]
local _dm1zcl6n = (_pi1ojcdl and {
(available(_auvhzb7r, _pi1ojcdl)),
} or {nil})[1]
if _dm1zcl6n then
_thilaja7._vuzIbe1n = _auvhzb7r
return _dm1zcl6n
end
end
end
local _vuzIbe1n = _thilaja7._vuzIbe1n
local _pItrcldm = (_vuzIbe1n and {
_iivsec3v[_vuzIbe1n],
} or {nil})[1]
local _Ipitwq1w = (_vuzIbe1n and _pItrcldm and {
(available(_vuzIbe1n, _pItrcldm)),
} or {nil})[1]
if _Ipitwq1w then
return _Ipitwq1w
end
local _jIxkOs32 = nil
local _zarilfdn = nil
for _auvhzb7r, _pi1ojcdl in _iivsec3v do
local _dm1zcl6n = available(_auvhzb7r, _pi1ojcdl)
if _dm1zcl6n and (not _jIxkOs32 or _dm1zcl6n._zgmedp98 < _jIxkOs32._zgmedp98 or (_dm1zcl6n._zgmedp98 == _jIxkOs32._zgmedp98 and _dm1zcl6n._lc1Old7n < _jIxkOs32._lc1Old7n)) then
_jIxkOs32, _zarilfdn = _dm1zcl6n, _auvhzb7r
end
end
_thilaja7._vuzIbe1n = _zarilfdn
return _jIxkOs32
end
return table.freeze(_erqItrdi)
end
_inmyid4 _phzj0I3.V()
local _aifzjs8 = _phzj0I3._lIferb1r.V
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.V = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _yhxtrs5r = _phzj0I3.w()
local _zptqar1y = _phzj0I3.l()
_phzj0I3.c()
local _ozvye01u = _phzj0I3.k()
local _qnuziq8d = _phzj0I3.H()
local _erqItrdi = _phzj0I3.V()
local _pxlOicdo = 2
local _Ifnmhsdp = math.cos(math.rad((46+14)))
local _inmyid4 _1llbqu1s()
local _xgwif09m = _zptqar1y._auvhzb7r()
local _lxdhyz9n = _zptqar1y.controller(_D({7,(26+10),49,55,(7+25),53,(28+4),49,(18+5),59,(15+43),(23+9),38,(5+54),(38+18),(1+55),(10+39),38}))
local _0byh0udq = _zptqar1y.client({
_D({29,(22+10),(24+25),57,0,45,(31+5),49,39}),
_D({(5+20),(3+46),(26+30),49,(15+34)}),
}).StartShooting
assert(type(_0byh0udq) == _D({(39+11),33,(49+9),(32+23),32,61,(19+40),58}), _D({6,29,2,21,24,(2+5),(23+93),25,(26+23),56,(33+16),49,(85+37),(6+1),32,(10+43),(6+32),32,7,(57+3),59,59,32,61,58,(9+42),116,(34+27),(38+1),(30+86),(28+5),(51+7),53,(21+13),(32+21),(41+20),56,53,54,(34+22),49}))
local _inmyid4 _qakj0v9z()
local _udojzw49 = _ozvye01u.Workspace.CurrentCamera
return (_udojzw49 and {
_udojzw49.CFrame.Position,
} or {nil})[1]
end
return {
_0byh0udq = _0byh0udq,
_sgikqhd5 = _yhxtrs5r.executor(),
_esjabg2c = _inmyid4(_Oz1qkn2a)
return not _Oz1qkn2a:IsEquipping() and tick() >= _Oz1qkn2a._attack_cooldown and (not _Oz1qkn2a.Info.NeedsAmmoToAttack or _Oz1qkn2a:Get(_D({(8+13),57,(55+2),(10+49)})) > 0)
end,
_uxjavg42 = _inmyid4(_Oz1qkn2a, range)
local _nfrsyI27 = _xgwif09m._rleiun6y
local _0Ocjin9x = (_nfrsyI27 and {
(_nfrsyI27:FindFirstChild(_D({28,33,(23+34),53,58,(39+20),61,(32+16),(1+5),59,(42+17),32,4,53,(28+10),(7+25)}))),
} or {nil})[1]
local _udojzw49 = _ozvye01u.Workspace.CurrentCamera
local _wOdfbr3u = _lxdhyz9n.CurrentDuelSubject
local _iivsec3v = (type(_wOdfbr3u) == _D({(7+25),(37+16),54,56,(4+45)}) and {
_wOdfbr3u._duelers_by_player,
} or {nil})[1]
if not _0Ocjin9x or not _0Ocjin9x:IsA(_D({(13+9),(43+10),39,(13+36),(3+1),(18+35),38,32})) or not _udojzw49 or type(_iivsec3v) ~= _D({(28+4),(24+29),54,56,(15+34)}) then
return nil
end
if type(_wOdfbr3u._ziyrnsm5) ~= _D({(4+28),(29+24),54,(48+8),(18+31)}) or _wOdfbr3u._ziyrnsm5.Status ~= _D({6,59,(18+15),(3+55),(28+20),7,(9+23),53,38,(30+2),(46+3),48}) then
return nil
end
local _dpOyfcdr = tonumber(_Oz1qkn2a.Info.AttackReach) or 0
local _oplzeI2k,_amxqhs5i = _udojzw49.CFrame.Position, _udojzw49.CFrame.LookVector
local _jIxkOs32,_hcujifds = nil, _Ifnmhsdp
for _auvhzb7r, _pi1ojcdl in _iivsec3v do
local _dm1zcl6n = _erqItrdi._mljghcec(_auvhzb7r, _pi1ojcdl, _xgwif09m)
if _dm1zcl6n then
local _rIzty03g = _dm1zcl6n._1axbll3f.Position
local _ysyqdc37 = (_rIzty03g - _0Ocjin9x.Position).Magnitude
local _Oe1hijdt = (_rIzty03g - _oplzeI2k).Unit:Dot(_amxqhs5i)
if _ysyqdc37 > _dpOyfcdr and _ysyqdc37 <= range and _Oe1hijdt >= _hcujifds then
_jIxkOs32, _hcujifds = _dm1zcl6n._1axbll3f, _Oe1hijdt
end
end
end
return _jIxkOs32
end,
_eOzsgk5h = _inmyid4(_xcwwxj6i, _sbc1qf9e)
local _rIzty03g = _sbc1qf9e.Position
local _oplzeI2k = _qakj0v9z() or _rIzty03g
local _1errjhdu = _rIzty03g - _oplzeI2k
local _ozstO0dv = (_1errjhdu.Magnitude > _pxlOicdo and {
(_rIzty03g - _1errjhdu.Unit * _pxlOicdo),
} or {_oplzeI2k})[1]
local _eOzsgk5h = CFrame.lookAt(_ozstO0dv, _rIzty03g)
for _vwzrjwbd, _ymOwsg89 in _qnuziq8d._libaon9u(_eOzsgk5h, _sbc1qf9e)do
_xcwwxj6i[_vwzrjwbd] = _ymOwsg89
end
end,
}
end
local _nklsz0dw = {}
_inmyid4 _nklsz0dw._comdkOu9(_benx0zbz, _gexmre6t, dependencies)
local _oIjOrb63 = dependencies or _1llbqu1s()
_yhxtrs5r._zOgmlI5u(_benx0zbz, _oIjOrb63._sgikqhd5, _oIjOrb63._0byh0udq, _inmyid4(
_nricws5t
)
return _inmyid4(_Oz1qkn2a, _cgveIao0, ...)
local _0vssbb5q = _gexmre6t()
if _cgveIao0 or not _0vssbb5q._fIsIqdef or not _Oz1qkn2a.ClientFighter.IsLocalPlayer or not _oIjOrb63._esjabg2c(_Oz1qkn2a) then
return _nricws5t(_Oz1qkn2a, _cgveIao0, ...)
end
local _sbc1qf9e = _oIjOrb63._uxjavg42(_Oz1qkn2a, _0vssbb5q._qxnjcujf)
local _0uvm1d6m = table._d1llyu83(_nricws5t(_Oz1qkn2a, _cgveIao0, ...))
if _sbc1qf9e and _0uvm1d6m[1] == true and type(_0uvm1d6m[3]) == _D({32,53,54,(45+11),(18+31)}) then
_oIjOrb63._eOzsgk5h(_0uvm1d6m[3], _sbc1qf9e)
end
return table.unpack(_0uvm1d6m, 1, _0uvm1d6m.n)
end
end)
end
return table.freeze(_nklsz0dw)
end
_inmyid4 _phzj0I3.W()
local _aifzjs8 = _phzj0I3._lIferb1r.W
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.W = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _mOhb01dx = {}
local _lfigbedy = (9+7)
_inmyid4 _mOhb01dx._0izxing2(_dm1zcl6n, preferred, _qakj0v9z, _Ipitwq1w, _mfciOOei)
if _Ipitwq1w and (_Ipitwq1w.Position - _dm1zcl6n).Magnitude <= _lfigbedy and _mfciOOei(_Ipitwq1w.Position + _qakj0v9z, _dm1zcl6n) then
return _Ipitwq1w
end
if _mfciOOei(preferred + _qakj0v9z, _dm1zcl6n) then
return CFrame.new(preferred)
end
for _kurqhh2l, _ddpy0j8c in {
Vector3.new(3, 1, 0),
Vector3.new(-(2+1), 1, 0),
Vector3.new(0, 1, 3),
Vector3.new(0, 1, -(2+1)),
Vector3.new(3, 3, (1+2)),
Vector3.new(-3, (1+2), -3),
}do
local _rIzty03g = _dm1zcl6n + _ddpy0j8c
if _mfciOOei(_rIzty03g + _qakj0v9z, _dm1zcl6n) then
return CFrame.new(_rIzty03g)
end
end
return nil
end
return table.freeze(_mOhb01dx)
end
_inmyid4 _phzj0I3.X()
local _aifzjs8 = _phzj0I3._lIferb1r.X
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.X = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _dcplIr61 = _phzj0I3._xzjwet84()
local _mOhb01dx = _phzj0I3.X()
local _Owwlae6d = _phzj0I3._udasst5k()
local _wqvrIg8a = _phzj0I3.G()
local _qnuziq8d = _phzj0I3.H()
_phzj0I3.V()
local _fmlrbg6f = 0.05
local _alo0Od2s,_Orcmpk2t = 1.(4+71), 0.(16+9)
local _inmyid4 shield(_Igslm13t)
local _Oz1qkn2a = _Igslm13t.EquippedItem
if type(_Oz1qkn2a) == _D({32,53,54,(22+34),(43+6)}) and _Oz1qkn2a.Name == _D({(5+1),(42+19),59,(21+11),116,(3+4),60,(43+18),(44+5),56,48}) then
return true, true
end
for _kurqhh2l, carried in _Igslm13t.Items do
if carried.Name == _D({6,61,(45+14),(17+15),116,(5+2),(12+48),(57+4),(10+39),(5+51),48}) then
return true, false
end
end
return false, false
end
local _inmyid4 beyondShield(_dm1zcl6n, _qxnjcujf)
local _tkhjxodz,_Ipitwq1w = shield(_dm1zcl6n._Igslm13t)
if not _tkhjxodz then
return nil
end
local _raz1due0 = CFrame.new(_dm1zcl6n._1axbll3f.Position) * _dm1zcl6n._Igslm13t:GetRotationCFrame()
return (_raz1due0 * CFrame.new(0, 0, (_Ipitwq1w and {_qxnjcujf} or {
(-_qxnjcujf),
})[1])).Position
end
local _inmyid4 around(_dm1zcl6n, _qxnjcujf)
local _rIzty03g = _dm1zcl6n._1axbll3f.Position
local _oplzeI2k = beyondShield(_dm1zcl6n, _qxnjcujf) or _rIzty03g + Random.new():NextUnitVector() * _qxnjcujf
return CFrame.new(_oplzeI2k, _rIzty03g)
end
local _ltkxuOe1 = {}
_inmyid4 _ltkxuOe1.new(_oIjOrb63)
return {
_oIjOrb63 = _oIjOrb63,
_zpIvnk7t = nil,
meleeAt = tick(),
swingAt = tick(),
physicsAt = tick(),
shotAt = tick(),
spamAt = tick(),
hiding = false,
burstAt = nil,
burstAmmo = nil,
attackPose = nil,
attackTarget = nil,
attackItem = nil,
attackMode = nil,
attackPosition = nil,
poseFired = false,
equipItem = nil,
equipAt = 0,
reloadItem = nil,
reloadAt = 0,
}
end
local _inmyid4 _igI1cok(_wnjhynf1)
_wnjhynf1.attackPose, _wnjhynf1.attackTarget, _wnjhynf1.attackItem = nil, nil, nil
_wnjhynf1.attackMode, _wnjhynf1.attackPosition, _wnjhynf1.burstAt = nil, nil, nil
_wnjhynf1.burstAmmo = nil
_wnjhynf1.poseFired = false
end
_inmyid4 _ltkxuOe1._elpdpfks(_wnjhynf1)
_igI1cok(_wnjhynf1)
_wnjhynf1.hiding, _wnjhynf1.spamAt = false, tick()
_wnjhynf1.equipItem, _wnjhynf1.reloadItem, _wnjhynf1.equipAt, _wnjhynf1.reloadAt = nil, nil, 0, 0
end
local _inmyid4 _cqxiyffu(_wnjhynf1)
local _0vssbb5q = _wnjhynf1._oIjOrb63._gexmre6t()
if not _0vssbb5q._OOgakah4 then
_wnjhynf1.hiding, _wnjhynf1.spamAt, _wnjhynf1.burstAt = false, tick(), nil
return false
end
local _lvmfg114 = tick()
local _Oz1qkn2a,_pcyIficq,_wn0u1w7d = _wnjhynf1.attackItem, _wnjhynf1.burstAmmo, _wnjhynf1.burstAt
local _osOjece2 = _Oz1qkn2a and _pcyIficq and _wn0u1w7d and (_Oz1qkn2a._ziyrnsm5.Ammo or _pcyIficq) < _pcyIficq and (_Oz1qkn2a.Info.ShootCooldown or 0) > _0vssbb5q.voidAttack and _lvmfg114 >= _wn0u1w7d + _fmlrbg6f
if _wnjhynf1.hiding then
if _lvmfg114 >= _wnjhynf1.spamAt then
_wnjhynf1.hiding = false
end
elseif _osOjece2 or (_wnjhynf1.burstAt and _lvmfg114 >= _wnjhynf1.burstAt + math.max(_0vssbb5q.voidAttack, _fmlrbg6f)) or (not _wnjhynf1.attackPose and _lvmfg114 >= _wnjhynf1.spamAt) then
_wnjhynf1.hiding = true
_wnjhynf1.spamAt = _lvmfg114 + _0vssbb5q.voidHide
end
return _wnjhynf1.hiding
end
local _inmyid4 _srqfOOnp(_wnjhynf1, _Ovhlfp39, _rOvzfm4q)
_wnjhynf1._zpIvnk7t = _rOvzfm4q
if _rOvzfm4q then
_Ovhlfp39.CFrame = _rOvzfm4q
end
_wnjhynf1._oIjOrb63._jvvkqmiv(_Ovhlfp39)
end
local _inmyid4 settle(_wnjhynf1, _Ovhlfp39)
_igI1cok(_wnjhynf1)
_wnjhynf1.physicsAt = tick() + _fmlrbg6f
_srqfOOnp(_wnjhynf1, _Ovhlfp39, _wnjhynf1._oIjOrb63._iixejchb())
end
local _inmyid4 attach(_wnjhynf1, _Ovhlfp39, _Oz1qkn2a, _dm1zcl6n, _pqvtem6e, _gwuvqh6u)
local _Ipitwq1w,_rIzty03g = _wnjhynf1.attackPose, _wnjhynf1.attackPosition
local _pInqbIe3 = _pqvtem6e == _D({51,(5+28),(21+37)}) and _wnjhynf1.attackMode == _pqvtem6e and _wnjhynf1.attackItem == _Oz1qkn2a and _Ipitwq1w == _gwuvqh6u
local _wgf1eye4 = not _Ipitwq1w or (_wnjhynf1.attackTarget ~= _dm1zcl6n._1axbll3f and not _pInqbIe3) or _wnjhynf1.attackItem ~= _Oz1qkn2a or _wnjhynf1.attackMode ~= _pqvtem6e or not _rIzty03g or (_pqvtem6e == _D({51,33,(25+33)}) and _Ipitwq1w ~= _gwuvqh6u)
local _0j0g0c9d = _pqvtem6e ~= _D({51,33,58}) and _rIzty03g and (_dm1zcl6n._1axbll3f.Position - _rIzty03g).Magnitude > (1+1)
if _wgf1eye4 or (_0j0g0c9d and _wnjhynf1.poseFired) then
_Ipitwq1w = _gwuvqh6u
_wnjhynf1.attackPose, _wnjhynf1.attackTarget, _wnjhynf1.attackItem = _Ipitwq1w, _dm1zcl6n._1axbll3f, _Oz1qkn2a
_wnjhynf1.attackMode, _wnjhynf1.attackPosition = _pqvtem6e, _dm1zcl6n._1axbll3f.Position
_wnjhynf1.poseFired = false
if _wgf1eye4 then
_wnjhynf1.burstAt = nil
_wnjhynf1.burstAmmo = nil
end
local _v0l0tje5 = _wnjhynf1._oIjOrb63.replicationDelay
_wnjhynf1.physicsAt = tick() + math.max(_fmlrbg6f, (_v0l0tje5 and {
(_v0l0tje5()),
} or {_fmlrbg6f})[1])
end
_wnjhynf1.attackTarget = _dm1zcl6n._1axbll3f
local _rf0vzqe6 = assert(_Ipitwq1w)
_srqfOOnp(_wnjhynf1, _Ovhlfp39, _rf0vzqe6)
return _rf0vzqe6, tick() >= _wnjhynf1.physicsAt
end
local _inmyid4 beginBurst(_wnjhynf1, _lvmfg114)
_wnjhynf1.poseFired = true
if not _wnjhynf1.burstAt then
_wnjhynf1.burstAt = _lvmfg114
_wnjhynf1.burstAmmo = _wnjhynf1.attackItem._ziyrnsm5.Ammo
end
end
local _inmyid4 equip(_wnjhynf1, _Igslm13t, _Oz1qkn2a)
local _lvmfg114 = tick()
if _wnjhynf1.equipItem == _Oz1qkn2a and _lvmfg114 < _wnjhynf1.equipAt then
return
end
_wnjhynf1.equipItem, _wnjhynf1.equipAt = _Oz1qkn2a, _lvmfg114 + 0.(23+2)
local _uqk0ble7 = _wnjhynf1._oIjOrb63.equip
if _uqk0ble7 then
_uqk0ble7(_Igslm13t, _Oz1qkn2a)
else
task.spawn(_Igslm13t.EquipItem, _Igslm13t, _Oz1qkn2a._ziyrnsm5.ItemIndex)
end
end
local _inmyid4 knife(_wnjhynf1, _Igslm13t, _Ovhlfp39, _Oz1qkn2a, _dm1zcl6n)
local _oIjOrb63 = _wnjhynf1._oIjOrb63
if _Igslm13t.EquippedItem ~= _Oz1qkn2a then
equip(_wnjhynf1, _Igslm13t, _Oz1qkn2a)
settle(_wnjhynf1, _Ovhlfp39)
return _D({(5+29),59,(21+40),48,122,122,(38+84)})
end
if not _dm1zcl6n or tick() < (_Oz1qkn2a._equip_cooldown or 0) then
settle(_wnjhynf1, _Ovhlfp39)
return _D({34,(49+10),61,48,(49+73),(21+101),122})
end
if _cqxiyffu(_wnjhynf1) then
settle(_wnjhynf1, _Ovhlfp39)
return _D({34,59,61,(14+34),116,(4+35),(5+31),53,57,57,(53+8),58,(6+45),122,(106+16),(59+63)})
end
local _lvmfg114 = tick()
local _raz1due0 = (type(_dm1zcl6n._Igslm13t.GetRotationCFrame) == _D({(13+37),(24+9),58,55,(24+8),61,59,58}) and {
(CFrame.new(_dm1zcl6n._1axbll3f.Position) * _dm1zcl6n._Igslm13t:GetRotationCFrame()),
} or {
_dm1zcl6n._1axbll3f.CFrame,
})[1]
local _0uyldee8 = _raz1due0 * CFrame.new(0, 0, (1+2))
local _kfyuudy = _wnjhynf1.attackPose
local _gwuvqh6u,_esjabg2c = attach(_wnjhynf1, _Ovhlfp39, _Oz1qkn2a, _dm1zcl6n, _D({(42+21),58,61,(23+27),(48+1)}), _0uyldee8)
local _eOzsgk5h = CFrame.lookAt(_gwuvqh6u.Position, _dm1zcl6n._1axbll3f.Position)
if _kfyuudy ~= _gwuvqh6u or (_esjabg2c and _lvmfg114 >= _wnjhynf1.swingAt) then
local _1ncowc5a,_0elpkt5b = _eOzsgk5h:ToOrientation()
_dcplIr61.send(_oIjOrb63._gIIqwm65, _Owwlae6d._1lhdej6r(_1ncowc5a, _0elpkt5b))
end
if _esjabg2c and _lvmfg114 >= _wnjhynf1.swingAt then
if not _qnuziq8d.send(_oIjOrb63.use, _oIjOrb63._fvrOul9o, _Oz1qkn2a, _eOzsgk5h, _dm1zcl6n._1axbll3f, true) then
settle(_wnjhynf1, _Ovhlfp39)
return _D({(57+4),58,34,53,56,(1+60),48,116,63,58,(35+26),50,49,116,53,58,61,57,(10+43),32,61,59,(5+53),(118+4),(99+23),(44+78),116,(111+13),34,59,(5+56),(18+30),125})
end
_wnjhynf1.swingAt = _lvmfg114 + 1 / (54+6)
beginBurst(_wnjhynf1, _lvmfg114)
end
return (_esjabg2c and {
string.format(_D({54,53,55,63,(2+37),32,53,54,(10+44),61,58,(26+25),116,113,39,122,(28+94),122}), tostring(_dm1zcl6n._lc1Old7n)),
} or {
string.format(_D({(23+30),(18+14),(27+5),(26+27),55,(9+51),61,58,(10+41),(98+18),(7+106),39,122,122,(68+54)}), tostring(_dm1zcl6n._lc1Old7n)),
})[1]
end
local _inmyid4 melee(_wnjhynf1, _Igslm13t, _Ovhlfp39, _Oz1qkn2a, _dm1zcl6n)
local _oIjOrb63 = _wnjhynf1._oIjOrb63
local _inmyid4 _bkbzvrbn()
settle(_wnjhynf1, _Ovhlfp39)
_wnjhynf1.meleeAt = tick() + _fmlrbg6f
end
if _Igslm13t.EquippedItem ~= _Oz1qkn2a then
equip(_wnjhynf1, _Igslm13t, _Oz1qkn2a)
_bkbzvrbn()
return _D({(1+33),59,(16+45),(6+42),(107+15),(99+23),122})
end
if not _dm1zcl6n then
_bkbzvrbn()
return _D({(23+11),(2+57),61,(26+22),122,(22+100),122})
end
if tick() < (_Oz1qkn2a._equip_cooldown or 0) then
_bkbzvrbn()
return _D({(11+23),59,61,48,(25+97),(75+47),(77+45)})
end
if _cqxiyffu(_wnjhynf1) then
_bkbzvrbn()
return _D({(3+31),(8+51),(9+52),48,116,39,(1+35),53,57,57,(18+43),58,51,122,122,(102+20)})
end
local _lvmfg114 = tick()
local _gwuvqh6u,_esjabg2c = attach(_wnjhynf1, _Ovhlfp39, _Oz1qkn2a, _dm1zcl6n, _D({(34+23),(28+21),56,49,49}), around(_dm1zcl6n, (1+2)))
local _eOzsgk5h = CFrame.lookAt(_gwuvqh6u.Position, _dm1zcl6n._1axbll3f.Position)
if _esjabg2c and _lvmfg114 >= _wnjhynf1.meleeAt and _lvmfg114 >= _wnjhynf1.swingAt then
if not _qnuziq8d.send(_oIjOrb63.use, _oIjOrb63._fvrOul9o, _Oz1qkn2a, _eOzsgk5h, _dm1zcl6n._1axbll3f, false) then
_bkbzvrbn()
return _D({61,58,34,(3+50),(6+50),(59+2),(29+19),116,57,49,56,49,(21+28),116,(37+16),58,(14+47),57,53,32,(41+20),59,(12+46),(19+103),(90+32),122,116,124,34,59,(1+60),48,(5+120)})
end
_wnjhynf1.swingAt = _lvmfg114 + 1 / 60
beginBurst(_wnjhynf1, _lvmfg114)
end
return (_esjabg2c and {
string.format(_D({53,(14+18),(28+4),53,55,63,(39+22),(56+2),(25+26),(53+63),(39+74),(35+4),(12+110),(92+30),(70+52)}), tostring(_dm1zcl6n._lc1Old7n)),
} or {
string.format(_D({53,(2+30),32,(16+37),(35+20),60,61,(12+46),51,(72+44),(103+10),39,122,122,(64+58)}), tostring(_dm1zcl6n._lc1Old7n)),
})[1]
end
local _inmyid4 ammunition(_Oz1qkn2a)
if (_Oz1qkn2a._ziyrnsm5.Ammo or 0) > 0 then
return true, false
end
return false, (_Oz1qkn2a._ziyrnsm5.AmmoReserve or 0) == 0
end
local _inmyid4 reload(_wnjhynf1, _Oz1qkn2a)
local _oIjOrb63 = _wnjhynf1._oIjOrb63
local _lvmfg114 = tick()
if _wnjhynf1.reloadItem == _Oz1qkn2a and _lvmfg114 < _wnjhynf1.reloadAt then
return
end
_wnjhynf1.reloadItem, _wnjhynf1.reloadAt = _Oz1qkn2a, _lvmfg114 + 0.25
local _0uvm1d6m = {
_Oz1qkn2a:StartReloading(),
}
if table.remove(_0uvm1d6m, 1) ~= true then
return
end
local _qekfafe9 = table.remove(_0uvm1d6m, 1)
if type(_qekfafe9) ~= _D({39,32,38,(55+6),(21+37),(24+27)}) then
return
end
local _teghvg6l = {}
for _a0empw7a, _ymOwsg89 in _0uvm1d6m do
_teghvg6l[utf8._bqeolsb8(_a0empw7a)] = _ymOwsg89
end
_oIjOrb63.use(_Oz1qkn2a:Get(_D({(9+18),54,62,49,55,32,(23+6),(12+4)})), _oIjOrb63._fvrOul9o:ToEnum(_qekfafe9), _teghvg6l, nil)
end
local _inmyid4 chooseGun(_cqacknel, _0vssbb5q)
local _0vsIhqcr,_lfvyby8r,_lrultObm = 1, #_cqacknel, 1
if not _0vssbb5q.primary then
_0vsIhqcr, _lfvyby8r, _lrultObm = #_cqacknel, 1, -1
end
local _rnOkyz73 = nil
for _a0empw7a = _0vsIhqcr, _lfvyby8r, _lrultObm do
local _Oz1qkn2a = _cqacknel[_a0empw7a]
local _oqi0jyea,_mfukdleb = ammunition(_Oz1qkn2a)
local _mljghcec = {
_Oz1qkn2a = _Oz1qkn2a,
_oqi0jyea = _oqi0jyea,
_mfukdleb = _mfukdleb,
}
if _oqi0jyea or not _mfukdleb then
local _xIbvcmed = tick() < (_Oz1qkn2a._reload_cooldown or 0)
local _clvfwIee = _Oz1qkn2a._reload_threads
if _Oz1qkn2a.Info.ReloadType == _D({7,49,51,(37+20),(16+33),58,32,49,48}) and type(_clvfwIee) == _D({(13+19),(24+29),(43+11),56,49}) then
local _fIsIqdef = _clvfwIee[#_clvfwIee]
_xIbvcmed = _xIbvcmed or (_fIsIqdef ~= nil and coroutine._dwllgnac(_fIsIqdef) ~= _D({(10+38),(7+42),53,48}))
end
if not _0vssbb5q.swapWhenEmpty or (_oqi0jyea and not _xIbvcmed) then
return _mljghcec
end
_rnOkyz73 = _rnOkyz73 or _mljghcec
end
end
return _rnOkyz73
end
local _inmyid4 shoot(_oIjOrb63, _Oz1qkn2a, _dm1zcl6n, _eOzsgk5h, _qwijulhd)
for _kurqhh2l = 1, _qwijulhd do
local _teghvg6l = {
[_D({(1+7),101})] = {
[_D({8,(20+80)})] = _wqvrIg8a._d1llyu83(_eOzsgk5h),
[_D({8,101})] = _wqvrIg8a._d1llyu83(_eOzsgk5h),
[_D({(6+2),(85+17)})] = _dm1zcl6n._1axbll3f,
[_D({(7+1),(29+74)})] = _wqvrIg8a._d1llyu83(_wqvrIg8a.scatter()),
},
[_D({(6+2),102})] = true,
}
if _Oz1qkn2a.Name == _D({(1+5),(31+18),(13+21),59,56,(20+14),49,38}) then
_teghvg6l[_D({8,103})] = true
end
_oIjOrb63.use(_Oz1qkn2a:Get(_D({27,54,(59+3),49,55,(20+12),(18+11),16})), _oIjOrb63._fvrOul9o:ToEnum(_D({7,32,(41+12),38,(12+20),(3+4),60,59,59,(7+25),(53+8),(18+40),(27+24)})), _teghvg6l, nil)
end
end
local _inmyid4 _0izxing2(_wnjhynf1, _Igslm13t, _Ovhlfp39, _cqacknel, _dm1zcl6n, _dwllgnac)
local _0vssbb5q = _wnjhynf1._oIjOrb63._gexmre6t()
local _rnOkyz73 = chooseGun(_cqacknel, _0vssbb5q)
if not _rnOkyz73 then
settle(_wnjhynf1, _Ovhlfp39)
return _D({(44+14),59,116,(22+11),39,(52+1),(5+49),56,(9+40),116,61,(28+4),49,(23+34),(35+89),(14+25),125,122,(60+62),(23+99),116,(97+27),34,(18+41),61,(22+26),125})
end
local _Oz1qkn2a = _rnOkyz73._Oz1qkn2a
if _Igslm13t.EquippedItem ~= _Oz1qkn2a then
equip(_wnjhynf1, _Igslm13t, _Oz1qkn2a)
settle(_wnjhynf1, _Ovhlfp39)
return _D({(15+19),(46+13),(58+3),48,(72+50),122,122})
end
if _Oz1qkn2a.Info.ReloadType == _D({7,(29+20),(12+39),57,49,58,32,49,48}) then
local _clvfwIee = _Oz1qkn2a._reload_threads
local _zglqqteg = _clvfwIee[#_clvfwIee]
if _zglqqteg and coroutine._dwllgnac(_zglqqteg) ~= _D({48,(37+12),53,48}) then
settle(_wnjhynf1, _Ovhlfp39)
return _D({(16+22),49,56,(34+25),53,(41+7),61,(49+9),51,122,(37+85),122})
end
end
local _lvmfg114 = tick()
if _lvmfg114 < (_Oz1qkn2a._equip_cooldown or 0) then
settle(_wnjhynf1, _Ovhlfp39)
return _D({34,59,61,(41+7),(29+93),122,122})
end
if _lvmfg114 < (_Oz1qkn2a._reload_cooldown or 0) then
settle(_wnjhynf1, _Ovhlfp39)
return _D({(14+24),49,(3+53),(38+21),(27+26),48,(21+40),58,(1+50),122,(84+38),122})
end
if _dwllgnac ~= _D({(5+1),(16+43),33,58,48,(3+4),32,(31+22),38,(4+28),(38+11),(19+29)}) then
settle(_wnjhynf1, _Ovhlfp39)
return _D({(19+15),59,61,48,(104+18),(11+111),122})
end
if not _rnOkyz73._oqi0jyea and not _rnOkyz73._mfukdleb then
reload(_wnjhynf1, _Oz1qkn2a)
settle(_wnjhynf1, _Ovhlfp39)
return _D({(16+22),49,(26+30),(10+49),53,48,(16+45),58,(29+22),(81+41),122,(51+71)})
end
if not _dm1zcl6n then
settle(_wnjhynf1, _Ovhlfp39)
return _D({(19+15),(10+49),(8+53),48,122,122,(79+43)})
end
if _cqxiyffu(_wnjhynf1) then
settle(_wnjhynf1, _Ovhlfp39)
return _D({34,(42+17),61,48,116,39,(26+10),(35+18),(50+7),57,(50+11),58,51,(91+31),122,122})
end
local _rIzty03g = _dm1zcl6n._1axbll3f.Position
local _1rvjrieh = beyondShield(_dm1zcl6n, 2) or _rIzty03g + Vector3.new(0, (1+2), 0)
local _qakj0v9z = Vector3.new(0, (_Igslm13t:IsCrouching() and {_Orcmpk2t} or {_alo0Od2s})[1], 0)
local _mfciOOei = _wnjhynf1._oIjOrb63._mfciOOei or _inmyid4(_from, _to)
return true
end
local _k1hnwwej = shield(_dm1zcl6n._Igslm13t)
local _Ipitwq1w = (_wnjhynf1.attackMode == _D({(8+43),33,58}) and _wnjhynf1.attackItem == _Oz1qkn2a and not _k1hnwwej and {
_wnjhynf1.attackPose,
} or {nil})[1]
local _axysodek = (_Ipitwq1w and not _wnjhynf1.poseFired and _wnjhynf1.attackTarget == _dm1zcl6n._1axbll3f and _mfciOOei(_Ipitwq1w.Position + _qakj0v9z, _rIzty03g) and {_Ipitwq1w} or {
(_mOhb01dx._0izxing2(_rIzty03g, _1rvjrieh, _qakj0v9z, _Ipitwq1w, _mfciOOei)),
})[1]
if not _axysodek then
settle(_wnjhynf1, _Ovhlfp39)
return string.format(_D({54,56,(24+35),55,63,(3+46),(13+35),116,113,(28+11),(6+116),(39+83),122,(28+88),(24+100),34,(57+2),61,48,(10+115)}), tostring(_dm1zcl6n._lc1Old7n))
end
local _gwuvqh6u,_esjabg2c = attach(_wnjhynf1, _Ovhlfp39, _Oz1qkn2a, _dm1zcl6n, _D({51,(8+25),(55+3)}), _axysodek)
local _eOzsgk5h = CFrame.lookAt(_gwuvqh6u.Position + _qakj0v9z, _rIzty03g)
if _esjabg2c and _lvmfg114 >= _wnjhynf1.shotAt then
_wnjhynf1.shotAt = _lvmfg114 + 1 / (11+109)
beginBurst(_wnjhynf1, _lvmfg114)
shoot(_wnjhynf1._oIjOrb63, _Oz1qkn2a, _dm1zcl6n, _eOzsgk5h, _0vssbb5q.shootAttempts)
end
return (_esjabg2c and {
string.format(_D({63,61,(2+54),(23+33),(29+32),(38+20),(46+5),(38+78),113,(21+18),122,(38+84),(45+77)}), tostring(_dm1zcl6n._lc1Old7n)),
} or {
string.format(_D({53,(12+20),(17+15),(38+15),55,60,(49+12),58,51,116,113,(6+33),(115+7),(116+6),122}), tostring(_dm1zcl6n._lc1Old7n)),
})[1]
end
_inmyid4 _ltkxuOe1._gdcnab7i(
_wnjhynf1,
_Igslm13t,
_Ovhlfp39,
_dm1zcl6n,
_dwllgnac,
_deltaTime
)
_wnjhynf1._zpIvnk7t = nil
local _pqvtem6e = _wnjhynf1._oIjOrb63._gexmre6t()._pqvtem6e
local _cqacknel,_rnOkyz73 = {}, nil
for _kurqhh2l, _Oz1qkn2a in _Igslm13t.Items do
if _Oz1qkn2a.Info.Type == _D({(10+9),(29+4),58}) then
table.insert(_cqacknel, _Oz1qkn2a)
elseif _pqvtem6e == _D({(27+36),(29+29),61,50,(41+8)}) and _Oz1qkn2a.Name == _D({31,(22+36),(37+24),(28+22),(47+2)}) then
_rnOkyz73 = _Oz1qkn2a
break
elseif _pqvtem6e == _D({(42+15),(9+40),(48+8),(37+12),(35+14)}) and _Oz1qkn2a.Info.Type == _D({25,49,(7+49),(34+15),49}) then
_rnOkyz73 = _Oz1qkn2a
break
end
end
local _ojrytIem
if _rnOkyz73 and _pqvtem6e == _D({(62+1),(6+52),61,50,49}) then
_ojrytIem = knife(_wnjhynf1, _Igslm13t, _Ovhlfp39, _rnOkyz73, _dm1zcl6n)
elseif _rnOkyz73 then
_ojrytIem = melee(_wnjhynf1, _Igslm13t, _Ovhlfp39, _rnOkyz73, _dm1zcl6n)
elseif #_cqacknel > 0 then
_ojrytIem = _0izxing2(_wnjhynf1, _Igslm13t, _Ovhlfp39, _cqacknel, _dm1zcl6n, _dwllgnac)
else
_ojrytIem = _D({61,58,(11+23),(5+48),56,(56+5),48,116,35,49,(22+31),(26+10),59,(49+9),(18+21),116,50,59,38,116,38,(42+11),(14+37),49,54,59,(9+23)})
end
return _wnjhynf1._zpIvnk7t, _ojrytIem
end
return table.freeze(_ltkxuOe1)
end
_inmyid4 _phzj0I3.Y()
local _aifzjs8 = _phzj0I3._lIferb1r.Y
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.Y = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _1luar15 = _phzj0I3.a()
local _yhxtrs5r = _phzj0I3.w()
local _zptqar1y = _phzj0I3.l()
_phzj0I3.c()
local _g0jn1a1z = _phzj0I3.m()
local _ozvye01u = _phzj0I3.k()
local _ry0kqien = _g0jn1a1z.new(_D({(5+45),(34+27),51,(13+47),(3+29),(25+24),(23+15),116,(27+22),(7+27),(28+21),58,(29+3),39}), _inmyid4(
_Oldexx20,
services
)
local _sgikqhd5 = _yhxtrs5r.executor()
local _v10rdc46 = _zptqar1y.controller(_D({(3+15),(25+36),(1+50),60,(4+28),49,38,(19+4),59,(32+26),(6+26),38,59,56,56,49,38}))
local _pdmpxgeo = {}
local _fnzIlkd3,_zOgmlI5u = nil, nil
local _inmyid4 follow(_Igslm13t)
if _fnzIlkd3 and rawget(_fnzIlkd3, _D({6,(6+43),36,56,61,(46+9),53,(2+30),49,(3+15),38,59,(13+44),(4+3),(28+21),(9+29),34,(16+33),38})) == _zOgmlI5u then
rawset(_fnzIlkd3, _D({6,49,(20+16),(54+2),(24+37),55,(3+50),(22+10),(8+41),18,(2+36),59,(36+21),(2+5),(37+12),38,34,49,(19+19)}), nil)
end
_fnzIlkd3, _zOgmlI5u = _Igslm13t, nil
if type(_Igslm13t) ~= _D({(5+27),(15+38),54,(12+44),(45+4)}) then
return
end
local _nricws5t = _Igslm13t.ReplicateFromServer
_zOgmlI5u = _inmyid4(self, _avvtjyi, ...)
for heard in _pdmpxgeo do
local _olcxlmp = _1luar15.capture(heard, _avvtjyi, ...)
if _olcxlmp then
_Oldexx20:_bplhsef(string.format(_D({21,116,50,(43+18),51,60,(26+6),(10+39),38,(39+77),49,34,49,(23+35),32,(69+47),(50+6),(50+11),(17+22),32,(7+42),58,(31+18),38,116,50,53,61,56,49,48,110,(8+108),113,39}), tostring(_olcxlmp)))
end
end
return _nricws5t(self, _avvtjyi, ...)
end
_sgikqhd5.disguise(_zOgmlI5u, _nricws5t)
rawset(_Igslm13t, _D({(5+1),49,36,56,61,55,53,32,49,18,38,59,(4+53),(4+3),(36+13),38,34,49,38}), _zOgmlI5u)
end
follow(_v10rdc46.LocalFighter)
_Oldexx20:connect(_ozvye01u._slOvfual.Heartbeat, _inmyid4()
if _v10rdc46.LocalFighter ~= _fnzIlkd3 then
follow(_v10rdc46.LocalFighter)
end
end)
_Oldexx20:add(_inmyid4()
follow(nil)
end)
return {_pdmpxgeo = _pdmpxgeo}
end)
local _edjrplep = {}
_inmyid4 _edjrplep.listen(_benx0zbz, services, listener)
local _jtilIIeq = _g0jn1a1z.use(_benx0zbz, services, _ry0kqien)
_jtilIIeq._pdmpxgeo[listener] = true
_benx0zbz:add(_inmyid4()
_jtilIIeq._pdmpxgeo[listener] = nil
end)
end
return table.freeze(_edjrplep)
end
_inmyid4 _phzj0I3.Z()
local _aifzjs8 = _phzj0I3._lIferb1r.Z
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.Z = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _ps01pier = {}
local _ynl1cses = (3+5)
_inmyid4 _ps01pier.restore()
local _jaqotuet = setthreadidentity
if type(_jaqotuet) == _D({50,33,58,(47+8),(20+12),61,59,(20+38)}) then
_jaqotuet(_ynl1cses)
end
end
_inmyid4 _ps01pier._vuzIbe1n()
local _lstufmeu = getthreadidentity
if type(_lstufmeu) ~= _D({(7+43),(22+11),58,55,(24+8),61,(1+58),58}) then
return nil
end
local _lzhdtO0,_ymOwsg89 = pcall(_lstufmeu)
return (_lzhdtO0 and type(_ymOwsg89) == _D({(16+42),(6+27),57,54,49,(28+10)}) and {_ymOwsg89} or {nil})[1]
end
return table.freeze(_ps01pier)
end
_inmyid4 _phzj0I3._kurqhh2l()
local _aifzjs8 = _phzj0I3._lIferb1r._kurqhh2l
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r._kurqhh2l = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _uz1wltev = 2 ^ (8+12)
local _assuk0ew = {}
_inmyid4 _assuk0ew.resolver(_duel, _private, _d1rbpo7s)
return _inmyid4()
local _rIzty03g = _d1rbpo7s()
if _rIzty03g and _rIzty03g.Magnitude < _uz1wltev then
return CFrame.new(_rIzty03g.X, _uz1wltev, _rIzty03g.Z)
end
return CFrame.new(0, _uz1wltev, 0)
end
end
return table.freeze(_assuk0ew)
end
_inmyid4 _phzj0I3.aa()
local _aifzjs8 = _phzj0I3._lIferb1r.aa
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aa = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _hOuufo4c = _phzj0I3._dheuupb9()
local _ltkxuOe1 = _phzj0I3.Y()
local _dcplIr61 = _phzj0I3._xzjwet84()
local _iqIkIn7u = _phzj0I3.F()
local _Izmser6v = _phzj0I3.A()
local _edjrplep = _phzj0I3.Z()
local _ps01pier = _phzj0I3._kurqhh2l()
local _zptqar1y = _phzj0I3.l()
local _mOhb01dx = _phzj0I3.X()
local _ukbozl25 = _phzj0I3.n()
_phzj0I3.c()
_phzj0I3.m()
local _ozvye01u = _phzj0I3.k()
local _erqItrdi = _phzj0I3.V()
local _assuk0ew = _phzj0I3.aa()
local _1f0zay9k = 1
local _szzolpex = {}
_inmyid4 _szzolpex._comdkOu9(_benx0zbz, _gexmre6t, services, _tvqupI13, counterOn)
local _xgwif09m = _zptqar1y._auvhzb7r()
local _v10rdc46 = _zptqar1y.controller(_D({18,61,(12+39),(17+43),(24+8),(37+12),(36+2),23,(48+11),(37+21),32,(14+24),59,(39+17),56,(4+45),38}))
local _lxdhyz9n = _zptqar1y.controller(_D({7,(16+20),(48+1),55,(2+30),(50+3),32,49,23,59,(36+22),(26+6),38,(21+38),56,56,49,38}))
local _fvrOul9o = _zptqar1y.shared(_D({(5+12),58,(29+4),(50+7),24,(59+2),54,(25+13),(44+9),38,(11+34)}))
local _xgzt1Iey = _zptqar1y.shared(_D({(6+17),27,26,(3+4),0,(2+19),(21+5),0,7}))
local _hqdbrw9p = (_zptqar1y.remote({
_D({(5+1),49,36,(43+13),(37+24),(27+28),53,32,(60+1),(32+27),58}),
_D({(12+6),61,51,(3+57),32,(40+9),38}),
_D({1,39,(24+25),(20+9),32,49,57}),
}))
local _iOl1ee9v = setthreadidentity
local _0jtlOq9w = sethiddenproperty
local _sflrybez = _ozvye01u.Workspace.Terrain
local _d1rbpo7s = nil
local _emhIuhf0 = RaycastParams.new()
_emhIuhf0.FilterType = Enum.RaycastFilterType.Exclude
local _inmyid4 _wOdfbr3u()
local _vuzIbe1n = _lxdhyz9n.CurrentDuelSubject
return (type(_vuzIbe1n) == _D({32,53,(6+48),(43+13),(7+42)}) and {_vuzIbe1n} or {nil})[1]
end
_Izmser6v.use(_benx0zbz, services)
local _thilaja7 = _erqItrdi._thilaja7(_gexmre6t, _inmyid4(_bjkjri7)
_ps01pier.restore()
_tvqupI13(_bjkjri7)
end, _benx0zbz)
local _wnjhynf1 = _ltkxuOe1.new({
_gexmre6t = _gexmre6t,
_fvrOul9o = _fvrOul9o,
use = _inmyid4(...)
_hqdbrw9p:FireServer(...)
end,
_iixejchb = (_inmyid4()
local _idvy1uf2 = _assuk0ew.resolver(_wOdfbr3u, _xgzt1Iey.IS_PRIVATE_SERVER == true, _inmyid4()
return _d1rbpo7s
end)
local _snb0k1f3 = RaycastParams.new()
_snb0k1f3.FilterType = Enum.RaycastFilterType.Exclude
local _pqzyzof4 = 5
return _inmyid4()
local _0vssbb5q = _gexmre6t()
if _0vssbb5q and _0vssbb5q._qyqbmh75 then
local _rIzty03g = _d1rbpo7s
if typeof(_rIzty03g) == _D({2,(25+24),55,(7+25),59,(22+16),(54+49)}) then

elseif type(_rIzty03g) == _D({50,33,(29+29),(3+52),32,61,59,(55+3)}) then
_rIzty03g = _rIzty03g()
else
_rIzty03g = nil
end

if typeof(_d1rbpo7s) == _D({2,(5+44),(39+16),(26+6),59,38,103}) then
_rIzty03g = _d1rbpo7s
end
if typeof(_rIzty03g) ~= _D({2,(13+36),(10+45),32,(49+10),(37+1),(53+50)}) then
return _idvy1uf2()
end
local _Ovhlfp39 = _xgwif09m._rleiun6y and _xgwif09m._rleiun6y:FindFirstChild(_D({(5+23),33,57,(2+51),58,(57+2),(33+28),48,(3+3),59,(52+7),32,4,53,38,(5+27)}))
_snb0k1f3.FilterDescendantsInstances = _xgwif09m._rleiun6y and {_xgwif09m._rleiun6y} or {}
local _aetztb2i = _ozvye01u.Workspace:Raycast(_rIzty03g, Vector3.new(0, -500, 0), _snb0k1f3)
local _udasst5k = _aetztb2i and (_aetztb2i.Position.Y - _pqzyzof4) or (_rIzty03g.Y - _pqzyzof4)
return CFrame.new(_rIzty03g.X, _udasst5k, _rIzty03g.Z) * CFrame.Angles(math.rad((83+7)), 0, 0)
end
return _idvy1uf2()
end
end)(),
_gIIqwm65 = _dcplIr61.use(_benx0zbz, services),
_mfciOOei = _inmyid4(_oplzeI2k, _eexnetll)
return _ozvye01u.Workspace:Raycast(_oplzeI2k, _eexnetll - _oplzeI2k, _emhIuhf0) == nil
end,
equip = _inmyid4(_Igslm13t, _Oz1qkn2a)
_benx0zbz:spawn(_Igslm13t.EquipItem, _Igslm13t, _Oz1qkn2a._ziyrnsm5.ItemIndex)
end,
replicationDelay = _inmyid4()
return math.max(0.05, _xgwif09m:GetNetworkPing() * (1+1) + 1 / 30)
end,
_jvvkqmiv = _inmyid4(_Ovhlfp39)
if type(_iOl1ee9v) == _D({(41+9),(20+13),(4+54),55,(2+30),61,(55+4),58}) then
_iOl1ee9v(8)
end
if type(_0jtlOq9w) == _D({50,33,58,(38+17),32,(6+55),59,(34+24)}) then
_0jtlOq9w(_Ovhlfp39, _D({4,(16+44),(30+15),(33+6),(39+22),(8+47),(13+26),6,(38+11),36,6,59,(27+32),(14+18),4,(24+29),(8+30),(8+24)}), _sflrybez)
end
end,
})
local _ljpuOIf5 = _fvrOul9o:ToEnum(_D({(12+16),(9+24),38,32,17,50,(43+7),49,55,32}))
_edjrplep.listen(_benx0zbz, services, _inmyid4(
_avvtjyi,
effect,
detail
)
if _avvtjyi ~= _D({(9+8),(40+18),32,61,32,(11+34),(2+21),60,(52+1),58,(24+27),(26+23),48}) or effect ~= _ljpuOIf5 or type(detail) ~= _D({(5+27),(49+4),(23+31),56,49}) then
return
end
local _1axbll3f = detail[_D({8,102})]
local _hbsllof6 = (typeof(_1axbll3f) == _D({29,(13+45),39,32,53,(1+57),(22+33),(2+47)}) and _1axbll3f.Parent and {
(_ozvye01u._vf0vcjak:GetPlayerFromCharacter(_1axbll3f.Parent)),
} or {nil})[1]
if _hbsllof6 and _hOuufo4c.ragebotActive(services) and _gexmre6t()._idpdOvah.attackers then
_erqItrdi.prioritize(_thilaja7, _hbsllof6, _xgwif09m)
end
end)
local _inmyid4 _ptmlz07l()
_ltkxuOe1._elpdpfks(_wnjhynf1)
_thilaja7._vuzIbe1n = nil
_ukbozl25._jaqotuet(services, nil)
end
_iqIkIn7u._idpdOvah(_benx0zbz, services, _1f0zay9k, _inmyid4(
_qcsyow6j,
_Ovhlfp39,
deltaTime
)
local _Igslm13t = _v10rdc46.LocalFighter
if not _gexmre6t()._fIsIqdef or counterOn() or type(_Igslm13t) ~= _D({(19+13),53,(34+20),56,49}) then
_ptmlz07l()
return nil
end
_d1rbpo7s = _qcsyow6j.Position
local _vuzIbe1n = _wOdfbr3u()
local _dwllgnac = (_vuzIbe1n and type(_vuzIbe1n._ziyrnsm5) == _D({(16+16),(41+12),(26+28),56,49}) and {
_vuzIbe1n._ziyrnsm5.Status,
} or {nil})[1]
local _iivsec3v = (_vuzIbe1n and {
_vuzIbe1n._duelers_by_player,
} or {nil})[1]
local _1xfyvlf7 = {}
if _xgwif09m._rleiun6y then
table.insert(_1xfyvlf7, _xgwif09m._rleiun6y)
end
if type(_iivsec3v) == _D({(6+26),(9+44),54,56,(48+1)}) then
for _auvhzb7r in _iivsec3v do
if _auvhzb7r._rleiun6y then
table.insert(_1xfyvlf7, _auvhzb7r._rleiun6y)
end
end
end
local _udojzw49 = _ozvye01u.Workspace.CurrentCamera
if _udojzw49 then
table.insert(_1xfyvlf7, _udojzw49)
end
_emhIuhf0.FilterDescendantsInstances = _1xfyvlf7
local _inmyid4 reachable(_hmmdje41)
if _gexmre6t()._pqvtem6e ~= _D({51,33,58}) then
return true
end
local _rIzty03g = _hmmdje41._1axbll3f.Position
local _qakj0v9z = Vector3.new(0, _Igslm13t:IsCrouching() and 0.(11+14) or 1.(41+34), 0)
return _mOhb01dx._0izxing2(_rIzty03g, _rIzty03g + Vector3.new(0, (2+1), 0), _qakj0v9z, _wnjhynf1.attackPose, _inmyid4(
_oplzeI2k,
_eexnetll
)
return _ozvye01u.Workspace:Raycast(_oplzeI2k, _eexnetll - _oplzeI2k, _emhIuhf0) == nil
end) ~= nil
end
local _dm1zcl6n = (_dwllgnac == _D({6,59,33,58,(5+43),(5+2),32,53,38,(4+28),49,(21+27)}) and type(_iivsec3v) == _D({32,53,54,56,(40+9)}) and {
(_erqItrdi._uxjavg42(_thilaja7, _iivsec3v, _xgwif09m, reachable)),
} or {nil})[1]
local _zpIvnk7t,_ojrytIem = _ltkxuOe1._gdcnab7i(_wnjhynf1, _Igslm13t, _Ovhlfp39, _dm1zcl6n, _dwllgnac, deltaTime)
_ukbozl25._jaqotuet(services, {
_dwllgnac = _ojrytIem,
_dm1zcl6n = (_dm1zcl6n and {
_dm1zcl6n._1axbll3f,
} or {nil})[1],
})
local _0vssbb5q = _gexmre6t()
if _zpIvnk7t and typeof(_zpIvnk7t) == _D({(16+7),(1+17),(26+12),(42+11),57,(37+12)}) then
local _cfllszax = _zpIvnk7t.Position
if _0vssbb5q._ccfseth7 and _dm1zcl6n and _dm1zcl6n._1axbll3f then
local _j1iytlf8 = tonumber(_0vssbb5q._ebecvhh8) or 6
local _olpI0adg = tonumber(_0vssbb5q._gobwubh9) or 6
local _0kjwzg7c = tick() * _olpI0adg
local _blidfsaw = _dm1zcl6n._1axbll3f.Position
_cfllszax = Vector3.new(
_blidfsaw.X + math.cos(_0kjwzg7c) * _j1iytlf8,
_blidfsaw.Y + 2,
_blidfsaw.Z + math.sin(_0kjwzg7c) * _j1iytlf8
)
_zpIvnk7t = CFrame.new(_cfllszax, _blidfsaw)
elseif _0vssbb5q.fakePosition then
local _1jyhxoay = tonumber(_0vssbb5q.fakeDistance) or 8
local _0elpkt5b = tick() * 1.7
local _ddpy0j8c = Vector3.new(math.cos(_0elpkt5b) * _1jyhxoay, 1.(1+4), math.sin(_0elpkt5b) * _1jyhxoay)
local _amxqhs5i = _dm1zcl6n and _dm1zcl6n._1axbll3f and _dm1zcl6n._1axbll3f.Position or (_cfllszax + _zpIvnk7t.LookVector)
_cfllszax = _d1rbpo7s + _ddpy0j8c
_zpIvnk7t = CFrame.new(_cfllszax, _amxqhs5i)
end
end
return _zpIvnk7t
end, _ptmlz07l)
_benx0zbz:add(_ptmlz07l)
end
return table.freeze(_szzolpex)
end
_inmyid4 _phzj0I3.ab()
local _aifzjs8 = _phzj0I3._lIferb1r.ab
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.ab = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _c00a1z26 = _phzj0I3.o()
local _zptqar1y = _phzj0I3.l()
_phzj0I3.c()
local _ozvye01u = _phzj0I3.k()
local _tlmaj1f9 = table.freeze({
HitboxBody = true,
HitboxHead = true,
PhysicalHitboxHead = true,
HitboxBodySmall = true,
HitboxHeadSmall = true,
FakeMass = true,
})
local _pwz1mafa = 1 / 60
local _qbsncsfb = (39+25)
local _mtqbyifc = {}
_inmyid4 _mtqbyifc._comdkOu9(_benx0zbz, _gexmre6t)
local _auvhzb7r = _zptqar1y._auvhzb7r()
local _v10rdc46 = _zptqar1y.controller(_D({18,(57+4),51,60,32,49,(26+12),23,59,(28+30),32,38,(13+46),(33+23),(43+13),49,(11+27)}))
local _lxdhyz9n = _zptqar1y.controller(_D({(1+6),(23+13),49,(41+14),32,53,32,(32+17),(2+21),(52+7),(30+28),(13+19),(3+35),59,56,(16+40),(12+37),38}))
local _chysopfd = _zptqar1y.client({
_D({23,56,(53+8),49,(47+11),(15+17),(1+5),49,36,(20+36),(15+46),(43+12),53,(30+2),49,(47+1),(12+11),(9+47),(40+13),39,39,(45+4),39}),
_D({(20+3),56,(17+44),(28+21),(4+54),(1+31),18,(57+4),51,(4+56),32,(32+17),38}),
_D({(7+16),(29+27),61,(14+35),58,(19+13),(6+23),32,49,57}),
})._jcziavq5
assert(type(_chysopfd) == _D({(25+25),(20+13),58,(29+26),32,61,59,(4+54)}), _D({6,29,(1+1),(5+16),24,7,(84+32),(15+8),(53+3),(2+59),(36+13),58,(7+25),29,32,(12+37),57,122,(22+7),58,36,(24+9),(24+8),116,61,39,(53+63),33,58,(50+3),(24+10),53,61,56,(31+22),(11+43),(35+21),49}))
local _rdcwld9q = Random.new()
local _iOl1ee9v = setthreadidentity
local _mfbhbIfe,_orzldgff,_zolckafg,_te1dijfh = 0, 0, 0, 0
local _vuzIbe1n = nil
local _bkbzvrbn = _inmyid4(_lvmfg114)
local _0vssbb5q = _gexmre6t()
local _ddpy0j8c = _0vssbb5q._bmOgtfgh
_zolckafg = _lvmfg114 + _0vssbb5q._cnxzvzgg + ((_ddpy0j8c > 0 and {
(_rdcwld9q:NextNumber(-_ddpy0j8c, _ddpy0j8c)),
} or {0})[1])
end
_bkbzvrbn(tick())
local _inmyid4 shoot(_Oz1qkn2a, _tqmnlk28, _lvmfg114)
local _0vssbb5q = _gexmre6t()
_vuzIbe1n = _tqmnlk28
_te1dijfh = _lvmfg114 + _0vssbb5q._mdfnwsgi
_orzldgff = _lvmfg114 + _0vssbb5q._cygefdgj
if type(_iOl1ee9v) == _D({50,(4+29),58,55,(4+28),61,59,58}) then
_iOl1ee9v(1)
end
local _zplm11fi,_olcxlmp = pcall(_chysopfd, _Oz1qkn2a, _D({(6+1),32,53,(2+36),(4+28),7,60,(52+7),59,32,61,(7+51),51}))
if type(_iOl1ee9v) == _D({(36+14),(20+13),(16+42),(21+34),32,61,59,(32+26)}) then
_iOl1ee9v((7+1))
end
if not _zplm11fi then
error(_olcxlmp, 0)
end
end
local _oglto1fj = _inmyid4(_udojzw49, _0vssbb5q)
local _emhIuhf0 = RaycastParams.new()
_emhIuhf0.CollisionGroup = _D({})
local _jctrzm3b = {}
local _dhq0uz3c = _ozvye01u.Workspace:FindFirstChild(_D({2,61,49,35,(5+20),(4+55),(37+11),(45+4),56,(6+33)}))
if _dhq0uz3c then
table.insert(_jctrzm3b, _dhq0uz3c)
end
if _auvhzb7r._rleiun6y then
table.insert(_jctrzm3b, _auvhzb7r._rleiun6y)
end
_emhIuhf0.FilterDescendantsInstances = _jctrzm3b
local _vuj1zm4g = _udojzw49.CFrame
local _gfIjtOfk = _vuj1zm4g.LookVector * _0vssbb5q._yskOszgk
for _kurqhh2l = 1, _qbsncsfb do
local _aetztb2i = _ozvye01u.Workspace:Raycast(_vuj1zm4g.Position, _gfIjtOfk, _emhIuhf0)
if not _aetztb2i or not _aetztb2i.Instance:IsA(_D({22,(36+17),(21+18),49,(3+1),53,38,32})) then
return nil, nil
end
local _1axbll3f = _aetztb2i.Instance
if _tlmaj1f9[_1axbll3f.Name] or _0vssbb5q._if1welgl[_1axbll3f.Name] then
_emhIuhf0:AddToFilter(_1axbll3f)
else
local _f1txjp3e = _1axbll3f:FindFirstAncestorOfClass(_D({25,59,(7+41),(31+18),56}))
local _tqmnlk28 = (_f1txjp3e and {
(_f1txjp3e:FindFirstChildOfClass(_D({(4+24),33,57,53,58,(13+46),(22+39),48}))),
} or {nil})[1]
return _f1txjp3e, _tqmnlk28
end
end
return nil, nil
end
_benx0zbz:connect(_ozvye01u._slOvfual.Heartbeat, _inmyid4()
if not _c00a1z26.alive(_v10rdc46.LocalFighter, _auvhzb7r) then
return
end
local _0vssbb5q = _gexmre6t()
if not _0vssbb5q._fIsIqdef then
return
end
local _lvmfg114 = tick()
if _lvmfg114 < _mfbhbIfe or _lvmfg114 < _orzldgff then
return
end
local _wOdfbr3u = _lxdhyz9n.CurrentDuelSubject
local _iivsec3v = (type(_wOdfbr3u) == _D({(2+30),53,(15+39),56,49}) and {
_wOdfbr3u._duelers_by_player,
} or {nil})[1]
local _Igslm13t = _v10rdc46.LocalFighter
if type(_iivsec3v) ~= _D({(26+6),(39+14),54,56,49}) or type(_Igslm13t) ~= _D({32,53,(41+13),56,(33+16)}) then
return
end
_mfbhbIfe = _lvmfg114 + _pwz1mafa
local _Oz1qkn2a = _Igslm13t.EquippedItem
local _udojzw49 = _ozvye01u.Workspace.CurrentCamera
if type(_Oz1qkn2a) ~= _D({(11+21),(35+18),54,(12+44),(41+8)}) or _Oz1qkn2a.Info.Type ~= _D({(3+16),33,58}) or not _udojzw49 then
return _bkbzvrbn(_lvmfg114)
end
if _0vssbb5q._grdapggn[_Oz1qkn2a.Name] and not _Oz1qkn2a:IsFullyAiming() then
return _bkbzvrbn(_lvmfg114)
end
local _f1txjp3e,_tqmnlk28 = _oglto1fj(_udojzw49, _0vssbb5q)
if not _f1txjp3e or not _tqmnlk28 then
return _bkbzvrbn(_lvmfg114)
end
if _tqmnlk28.Health <= 0 then
return
end
local _wfsIdsfl = _ozvye01u._vf0vcjak:GetPlayerFromCharacter(_f1txjp3e)
if not _wfsIdsfl then
return
end
local _pi1ojcdl = _iivsec3v[_wfsIdsfl]
if not _pi1ojcdl or _pi1ojcdl._is_ally then
return _bkbzvrbn(_lvmfg114)
end
local _0losoy3k = _pi1ojcdl.ClientFighter
if not _0losoy3k or _c00a1z26.invincible(_0losoy3k) then
return _bkbzvrbn(_lvmfg114)
end
if _0vssbb5q._0vssbb5q[_D({53,58,32,(58+3),(72+44),(21+42),(43+10),(3+29),(20+33),58,(35+18)})] and _c00a1z26.deflecting(_0losoy3k) then
return _bkbzvrbn(_lvmfg114)
end
if _te1dijfh < _lvmfg114 then
_vuzIbe1n = nil
end
if _vuzIbe1n == _tqmnlk28 or (_vuzIbe1n and _0vssbb5q._0vssbb5q[_D({(12+46),(54+5),(18+98),48,(1+48),56,(19+34),(14+31),(80+36),(29+25),49,32,(11+24),49,(3+46),(1+57),116,32,53,38,(48+3),49,(6+26),(25+14)})]) then
return shoot(_Oz1qkn2a, _tqmnlk28, _lvmfg114)
end
if _lvmfg114 >= _zolckafg then
shoot(_Oz1qkn2a, _tqmnlk28, _lvmfg114)
end
end)
end
return table.freeze(_mtqbyifc)
end
_inmyid4 _phzj0I3.ac()
local _aifzjs8 = _phzj0I3._lIferb1r.ac
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.ac = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _yhxtrs5r = _phzj0I3.w()
local _zptqar1y = _phzj0I3.l()
_phzj0I3.c()
local _ozvye01u = _phzj0I3.k()
local _mjqrvlfm,_dgnwblfn = _D({4,56,(51+2),(18+27),(2+19),(20+38),61,(45+12),53,32,(29+32),(43+16),(35+23)}), _D({8,100,4,(30+26),53,(10+35),(4+17),58,(54+7),(34+23),(29+24),(30+2),(31+30),59,58,(18+98)})
local _inmyid4 constantAt(_sgikqhd5, closure, _ymOwsg89)
for _a0empw7a, constant in _sgikqhd5.getconstants(closure)do
if constant == _ymOwsg89 then
return _a0empw7a
end
end
return nil
end
local _inmyid4 impactTime(visual)
local _lrultObm = visual._last_args[4] or 0.(3+2)
local _rssgbOfo = visual._last_args[6] or math.huge
local _wabqlifp = visual._impact_sphere.CFrame
for _a0empw7a, segment in visual._segments do
if segment.CFrame == _wabqlifp then
return math.min(_rssgbOfo, (_a0empw7a - (1+1)) * _lrultObm)
end
end
return nil
end
local _inmyid4 tracerSpread(_benx0zbz, _sgikqhd5, _0izxing2, _gexmre6t)
for _kurqhh2l, _ymOwsg89 in _sgikqhd5.getupvalues(_0izxing2._LocalTracers)do
if type(_ymOwsg89) == _D({32,(50+3),(28+26),(52+4),49}) and rawget(_ymOwsg89, _D({(16+11),27,22,(1+10),(8+8),17,(17+1),21,1,24,0,(9+2),(2+1),(3+18),6,26,11,16,17,(2+22),21,13})) ~= nil then
local _wpekwafq = _ymOwsg89.GetSpread
local _klrlb069 = setmetatable({}, {__index = _ymOwsg89})
_klrlb069.GetSpread = _inmyid4(a, b, c, _ptIdgigu, ...)
return _wpekwafq(a, b, c, _gexmre6t()._ptIdgigu and true or _ptIdgigu,
...)
end
_sgikqhd5.disguise(_klrlb069.GetSpread, _wpekwafq)
_yhxtrs5r.swapUpvalue(_benx0zbz, _sgikqhd5, _0izxing2._LocalTracers, _ymOwsg89, _klrlb069, _D({(5+27),60,(45+4),(111+5),(23+9),(14+24),(46+7),55,(7+42),(30+8),(30+9),115,(30+86),(35+4),36,(19+19),49,53,48}))
break
end
end
end
local _inmyid4 shotSpread(_benx0zbz, _sgikqhd5, _0izxing2, _gexmre6t)
return _yhxtrs5r._zOgmlI5u(_benx0zbz, _sgikqhd5, _0izxing2.StartShooting, _inmyid4(
_nricws5t
)
return _inmyid4(self, ...)
if not self.ClientFighter.IsLocalPlayer then
return _nricws5t(self, ...)
end
local _0uvm1d6m = table._d1llyu83(_nricws5t(self, ...))
if _0uvm1d6m[1] and _0uvm1d6m[(1+1)] == _D({7,32,(29+24),38,32,(5+2),60,(21+38),(28+31),32,(14+47),58,(34+17)}) then
if self.Name == _D({(5+1),(42+7),34,59,(19+37),(14+20),49,(35+3)}) then
_0uvm1d6m[5] = true
end
if _gexmre6t()._ptIdgigu then
_0uvm1d6m[(1+3)] = true
end
end
return table.unpack(_0uvm1d6m, 1, _0uvm1d6m.n)
end
end)
end
local _inmyid4 _vynbqbgy(
_benx0zbz,
_sgikqhd5,
_0byh0udq,
_wsOyxqg3,
_gexmre6t
)
local _rduOo0fr = _wsOyxqg3.PlayAnimation
assert(type(_rduOo0fr) == _D({50,(3+30),58,(19+36),(13+19),(8+53),(55+4),(24+34)}), _D({6,(1+28),(1+1),(2+19),24,7,(102+14),23,56,(46+15),(27+22),(38+20),(21+11),(1+1),61,49,(4+31),25,59,48,49,56,122,(2+2),(23+33),(11+42),(14+31),21,(21+37),(59+2),(11+46),(24+29),32,(2+59),59,58,116,61,(36+3),116,33,(5+53),53,34,(23+30),61,56,53,54,(8+48),(7+42)}))
local _mroxcnfs = _inmyid4(_gop1uh4u, _lc1Old7n, amount, ...)
local _Oz1qkn2a = _gop1uh4u.ClientItem
if _Oz1qkn2a.ClientFighter.IsLocalPlayer then
_Oz1qkn2a._shoot_cooldown = _Oz1qkn2a._shoot_cooldown - amount * (1 - _gexmre6t()._vynbqbgy / 100)
end
return _rduOo0fr(_gop1uh4u, _lc1Old7n, ...)
end
_sgikqhd5.disguise(_mroxcnfs, _rduOo0fr)
rawset(_wsOyxqg3, _dgnwblfn, _mroxcnfs)
_benx0zbz:add(_inmyid4()
if rawget(_wsOyxqg3, _dgnwblfn) == _mroxcnfs then
rawset(_wsOyxqg3, _dgnwblfn, nil)
end
end)
_yhxtrs5r.swapConstant(_benx0zbz, _sgikqhd5, _0byh0udq, _mjqrvlfm, _dgnwblfn, _D({32,(2+58),(29+20),(113+3),4,56,(30+23),45,21,58,(10+51),(14+43),53,32,(24+37),(42+17),(20+38),(91+25),(14+44),53,(33+24),(4+45),116,61,58,116,19,33,58,122,7,(4+28),(7+46),(14+24),(23+9),(5+2),60,(2+57),59,32,61,58,51}))
end
local _inmyid4 _aqoylIgz(_benx0zbz, _sgikqhd5, melee, _gexmre6t)
_yhxtrs5r._zOgmlI5u(_benx0zbz, _sgikqhd5, melee.StartShooting, _inmyid4(_nricws5t)
return _inmyid4(self, ...)
local _0uvm1d6m = table._d1llyu83(_nricws5t(self, ...))
local _mlmzzlft = _gexmre6t()._aqoylIgz / (87+13)
if _0uvm1d6m[1] == true and _mlmzzlft < 1 and self.ClientFighter.IsLocalPlayer then
local _wn0u1w7d = self._last_attack
self._attack_cooldown = _wn0u1w7d + (self._attack_cooldown - _wn0u1w7d) * _mlmzzlft
end
return table.unpack(_0uvm1d6m, 1, _0uvm1d6m.n)
end
end)
end
local _inmyid4 _jnjqkpgv(_benx0zbz, _sgikqhd5, _gexmre6t)
for _kurqhh2l, _gwwgpilw in _zptqar1y.shared(_D({29,32,49,57,24,(30+31),(26+28),38,53,38,(42+3)})).Items do
local _cqxiyffu = (type(_gwwgpilw) == _D({(29+3),53,(12+42),(5+51),49}) and {
(rawget(_gwwgpilw, _D({(12+17),(26+32),36,(17+16),32,(3+4),(19+17),53,57,(6+51),(13+48),(44+14),(44+7),(9+8),(52+6),(52+1),54,(30+26),49,(10+38)}))),
} or {nil})[1]
if type(_cqxiyffu) == _D({32,53,(8+46),(14+42),49}) and rawget(_cqxiyffu, _D({7,32,(50+3),38,32,(3+4),60,59,(56+3),(7+25),(3+58),58,51})) == false then
local _pkqfdpfv = false
_benx0zbz:add(_inmyid4()
setmetatable(_cqxiyffu, nil)
rawset(_cqxiyffu, _D({(1+6),(10+22),53,(24+14),(3+29),7,(50+10),(7+52),(38+21),(30+2),61,(56+2),51}), _pkqfdpfv)
end)
rawset(_cqxiyffu, _D({7,(14+18),53,38,(30+2),(1+6),(16+44),59,(51+8),(21+11),(23+38),58,51}), nil)
setmetatable(_cqxiyffu, {
__index = _sgikqhd5._0uqajn64(_inmyid4(_kurqhh2l, _vwzrjwbd)
if _vwzrjwbd ~= _D({7,32,(5+48),38,(19+13),7,60,59,(46+13),(1+31),(24+37),(55+3),(6+45)}) then
return nil
end
return _gexmre6t()._jnjqkpgv and 0 or _pkqfdpfv
end),
__newindex = _sgikqhd5._0uqajn64(_inmyid4(
_dm1zcl6n,
_vwzrjwbd,
_ymOwsg89
)
if _vwzrjwbd ~= _D({7,(16+16),53,(26+12),32,(5+2),60,59,(56+3),(11+21),(15+46),58,51}) then
rawset(_dm1zcl6n, _vwzrjwbd, _ymOwsg89)
else
_pkqfdpfv = _ymOwsg89
end
end),
})
end
end
end
local _inmyid4 explosions(_benx0zbz, _sgikqhd5, _tbmcIIg4, _gexmre6t)
return _yhxtrs5r._zOgmlI5u(_benx0zbz, _sgikqhd5, _tbmcIIg4._FinishThrow, _inmyid4(
_nricws5t
)
return _inmyid4(self, ...)
if self.Name ~= _D({19,38,49,58,(31+22),48,(18+31)}) or not self.ClientFighter.IsLocalPlayer then
return _nricws5t(self, ...)
end
local _0vssbb5q = _gexmre6t()._gpli0ggx
local _rOvzfm4q = nil
if _0vssbb5q[_D({49,44,36,(15+41),(52+7),(31+17),(34+15),(79+37),59,58,116,(26+6),60,38,59,(18+17)})] then
_rOvzfm4q = 0
elseif _0vssbb5q[_D({(8+41),(4+40),(15+21),56,59,48,49,(11+105),(4+55),(4+54),116,61,(18+39),(33+3),(2+51),55,(22+10)})] then
pcall(_inmyid4()
_rOvzfm4q = impactTime(self._trajectory_visual)
end)
end
local _0uvm1d6m = table._d1llyu83(_nricws5t(self, ...))
if _rOvzfm4q and type(_0uvm1d6m[(1+1)]) == _D({58,(30+3),57,54,49,38}) then
_0uvm1d6m[(1+1)] = _rOvzfm4q
end
return table.unpack(_0uvm1d6m, 1, _0uvm1d6m.n)
end
end)
end
local _inmyid4 fuses(_benx0zbz, _sgikqhd5, _tbmcIIg4, finishThrow, _gexmre6t)
local _ejfylhfw = getproto
local _hpcfct1o = {}
local _inmyid4 fuse(closure, normal, _tihOO0g0)
local _a0empw7a = constantAt(_sgikqhd5, closure, normal)
if _a0empw7a then
table.insert(_hpcfct1o, {
closure = closure,
_a0empw7a = _a0empw7a,
normal = normal,
_tihOO0g0 = _tihOO0g0,
})
end
end
fuse(_tbmcIIg4._StartThrow, _D({48,49,(3+53),(34+19),(37+8)}), _D({(19+16),(6+47),(44+17),32}))
fuse(finishThrow, _D({11,(16+39),59,(19+40),(14+49),11,48,49,(2+30),59,(24+34),(16+37),(8+24),49,(6+5),48,49,(39+17),53,(8+37)}), _D({8,(13+87)}))
pcall(_inmyid4()
fuse(_ejfylhfw(_tbmcIIg4._CreateTractoryVisual, 1), _D({(10+1),55,(5+54),(46+13),(13+50),(8+3),48,49,32,(17+42),58,53,32,49,11,48,(31+18),(44+12),53,45}), _D({8,(84+16)}))
end)
local _xlIuczfx = false
local _OfeOzffy = false
local _kIwpylfz = _inmyid4(_tihOO0g0)
_OfeOzffy = true
for _kurqhh2l, constant in _hpcfct1o do
_sgikqhd5.setconstant(constant.closure, constant._a0empw7a, (_tihOO0g0 and {
constant._tihOO0g0,
} or {
constant.normal,
})[1])
end
_xlIuczfx = _tihOO0g0
_OfeOzffy = false
end
_benx0zbz:connect(_ozvye01u._slOvfual.Heartbeat, _inmyid4()
local _tihOO0g0 = _gexmre6t()._gpli0ggx[_D({(37+1),49,(21+36),(6+53),(27+7),49,(20+96),50,33,39,(22+27)})] == true
if _OfeOzffy or _tihOO0g0 ~= _xlIuczfx then
_kIwpylfz(_tihOO0g0)
end
end)
for _kurqhh2l, constant in _hpcfct1o do
_benx0zbz:add(_inmyid4()
_sgikqhd5.setconstant(constant.closure, constant._a0empw7a, constant.normal)
end)
end
end
local _joOmxpg1 = {}
_inmyid4 _joOmxpg1._comdkOu9(_benx0zbz, _gexmre6t)
local _sgikqhd5 = _yhxtrs5r.executor()
local _0izxing2 = _zptqar1y.client({
_D({29,(14+18),(25+24),(36+21),0,45,(11+25),(35+14),(1+38)}),
_D({(13+6),(20+13),58}),
})
local _wsOyxqg3 = _zptqar1y.client({
_D({(4+19),56,(46+15),49,(13+45),32,(2+4),(42+7),36,(24+32),61,55,53,32,(25+24),48,(11+12),(41+15),53,39,39,(18+31),39}),
_D({23,56,61,49,58,32,(9+9),61,(10+41),60,(15+17),(47+2),38}),
_D({23,56,61,49,(2+56),(22+10),29,(18+14),(47+2),57}),
_D({23,(3+53),(53+8),49,(51+7),32,2,(60+1),(17+32),(16+19),(1+24),59,48,49,(24+32)}),
})
tracerSpread(_benx0zbz, _sgikqhd5, _0izxing2, _gexmre6t)
local _0byh0udq = shotSpread(_benx0zbz, _sgikqhd5, _0izxing2, _gexmre6t)
_vynbqbgy(_benx0zbz, _sgikqhd5, _0byh0udq, _wsOyxqg3, _gexmre6t)
_aqoylIgz(_benx0zbz, _sgikqhd5, _zptqar1y.client({
_D({(11+18),(6+26),(17+32),(42+15),0,45,(17+19),49,39}),
_D({(13+12),(1+48),(40+16),(45+4),(23+26)}),
}), _gexmre6t)
_jnjqkpgv(_benx0zbz, _sgikqhd5, _gexmre6t)
local _tbmcIIg4 = _zptqar1y.client({
_D({(17+12),(26+6),(9+40),57,0,45,36,(47+2),39}),
_D({0,(2+58),(7+31),59,35,(47+6),(42+12),(42+14),49}),
})
fuses(_benx0zbz, _sgikqhd5, _tbmcIIg4, explosions(_benx0zbz, _sgikqhd5, _tbmcIIg4, _gexmre6t), _gexmre6t)
end
return table.freeze(_joOmxpg1)
end
_inmyid4 _phzj0I3.ad()
local _aifzjs8 = _phzj0I3._lIferb1r.ad
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.ad = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
_phzj0I3._aifzjs8()
local _vrotvhd8 = _phzj0I3.U()
_phzj0I3._jeyndvjz()
_phzj0I3.W()
_phzj0I3.ab()
_phzj0I3.T()
_phzj0I3.ac()
_phzj0I3.ad()
local _wiItbmg5 = table.freeze({
_D({(8+20),(4+45),(22+31),(29+19)}),
_D({28,33,57,(32+21),58,(17+42),(27+34),(45+3),(5+1),59,59,32,(1+3),(25+28),38,32}),
_D({1,(8+28),(7+29),49,38,0,59,38,39,(30+29)}),
_D({24,59,(21+14),(3+46),(26+12),0,59,(10+28),(8+31),(2+57)}),
_D({24,(37+12),(22+28),32,(8+10),(45+14),(53+6),32}),
_D({24,(14+35),50,32,(7+17),(34+25),(23+12),(4+45),38,24,49,(3+48)}),
_D({24,49,(47+3),32,1,36,(22+14),(3+46),(6+32),(23+1),(10+39),(37+14)}),
_D({6,61,51,60,(14+18),(13+5),59,59,(6+26)}),
_D({(4+2),(48+13),51,(43+17),(23+9),24,59,(25+10),49,38,(20+4),49,(45+6)}),
_D({(4+2),(48+13),51,60,32,1,36,(26+10),49,38,24,(26+23),(27+24)}),
_D({24,49,50,32,(24+4),53,58,(24+24)}),
_D({24,(21+28),50,32,(20+4),59,(30+5),49,(25+13),(20+1),38,(17+40)}),
_D({(21+3),(32+17),50,(3+29),1,36,36,49,(34+4),(11+10),(22+16),57}),
_D({6,(23+38),(18+33),(33+27),(5+27),(25+3),(45+8),58,(41+7)}),
_D({(5+1),(55+6),(25+26),(24+36),32,24,(6+53),(16+19),(10+39),(14+24),(11+10),38,(43+14)}),
_D({6,(15+46),(36+15),(11+49),(12+20),1,(26+10),36,49,(13+25),21,38,(43+14)}),
})
local _inmyid4 silentAim(_ofnbvx71, _zbabfq1b)
local _wwrvacg6 = _ofnbvx71:_wwrvacg6(_zbabfq1b._bexlogx(_D({39,(5+56),56,(17+32),(32+26),(25+7),121,53,(27+34),57})), {
_mywbcx6 = _D({(18+31),(37+21),(45+8),(40+14),56,(24+25),(1+47)}),
default = false,
})
local _vwzrjwbd = _wwrvacg6:_vj0xvhrq(_zbabfq1b._bexlogx(_D({39,61,(13+43),(12+37),58,(16+16),121,53,61,(9+48),121,63,(25+24),(42+3)})), {
_mywbcx6 = _D({(5+34),61,56,49,58,(12+20),(16+100),(41+12),61,57}),
})
_ofnbvx71 = _ofnbvx71:dependent(_inmyid4()
return _wwrvacg6._ymOwsg89
end)
local _1ccbmh3m = _ofnbvx71:_wwrvacg6(_zbabfq1b._bexlogx(_D({39,(47+14),56,(18+31),58,(11+21),121,(25+28),61,(19+38),121,57,53,(7+51),61,(20+16),(16+17),56,53,(23+9),(33+28),59,58})), {
_mywbcx6 = _D({57,(29+24),(5+53),(16+45),36,(21+12),(32+24),53,32,(57+4),59,(11+47)}),
default = false,
tooltip = _D({39,(59+2),(19+37),(34+15),58,32,(103+13),53,(39+22),57,116,57,33,39,32,(31+85),(23+31),(48+1),(22+94),49,(46+12),53,54,(4+52),(8+41),48,120,116,59,(11+23),49,38,(10+28),61,48,49,39,(7+109),55,(55+1),59,(6+33),49,(8+31),32,116,(25+11),53,(37+1),(28+4)}),
})
local _sbdrhy31 = _ofnbvx71:_wwrvacg6(_zbabfq1b._bexlogx(_D({(38+1),(45+16),(50+6),49,(36+22),32,121,53,61,57,121,(43+12),56,59,(25+14),49,39,32,(6+115),(28+8),(27+26),(17+21),32})), {
_mywbcx6 = _D({55,(24+32),(25+34),(27+12),49,(15+24),32,(21+95),(27+9),53,38,32}),
default = false,
})
local _Oyuvolg7 = _ofnbvx71:_wwrvacg6(_zbabfq1b._bexlogx(_D({39,61,56,49,(31+27),32,121,53,61,57,(42+79),(21+13),61,(7+32),(12+21),(33+20),56,(30+31),(14+32),49})), {
_mywbcx6 = _D({34,(9+52),(10+29),33,(48+5),56,61,(18+28),(18+31)}),
default = true,
tooltip = _D({(39+22),(22+28),(108+8),(22+27),58,53,54,(45+11),49,48,(89+31),(53+63),(13+25),(41+8),48,(33+28),(18+20),(14+35),(54+1),(19+13),39,(19+97),(11+43),(11+22),(48+8),(40+16),(14+35),(14+18),(14+25),(33+83),(6+28),61,39,(31+2),53,(14+42),(33+23),45}),
})
local _0vssbb5q = _ofnbvx71:dependent(_inmyid4()
return _wwrvacg6._ymOwsg89
end)
local _rscqxpg8 = _vrotvhd8.build(_0vssbb5q, _zbabfq1b, _D({(6+33),(24+37),(4+52),49,(43+15),(6+26),(78+43),53,(3+58),(36+21)}))
local _j1iytlf8 = _ofnbvx71:_itagfds5(_zbabfq1b._bexlogx(_D({39,61,(32+24),(45+4),(48+10),(21+11),121,53,(2+59),(47+10),121,38,(8+45),48,(18+43),(23+10),39})), {
_mywbcx6 = _D({38,53,(41+7),(31+30),33,(18+21)}),
default = 100,
min = 0,
max = 1000,
rounding = 0,
increment = 5,
_01mltds2 = _D({(6+30),(12+32)}),
})
local _tlltbOg9 = _ofnbvx71:_itagfds5(_zbabfq1b._bexlogx(_D({39,(42+19),(50+6),(41+8),(27+31),(19+13),121,53,61,57,121,60,(27+34),32,121,55,(19+41),(1+52),58,55,49})), {
_mywbcx6 = _D({60,61,(11+21),(16+100),55,(38+22),(33+20),(43+15),55,(10+39)}),
default = (19+81),
min = 1,
max = (76+24),
rounding = 0,
_01mltds2 = _D({113}),
})
return _wwrvacg6, _inmyid4(_gexmre6t)
_gexmre6t._fIsIqdef, _gexmre6t._1ccbmh3m = _vwzrjwbd:_fIsIqdef(), _1ccbmh3m._ymOwsg89
_gexmre6t._sbdrhy31, _gexmre6t._Oyuvolg7 = _sbdrhy31._ymOwsg89, _Oyuvolg7._ymOwsg89
_gexmre6t._j1iytlf8, _gexmre6t._tlltbOg9 = _j1iytlf8._ymOwsg89, _tlltbOg9._ymOwsg89
_rscqxpg8(_gexmre6t._amxqhs5i, _j1iytlf8._ymOwsg89)
end
end
local _inmyid4 aimbot(_ofnbvx71, _zbabfq1b)
local _wwrvacg6 = _ofnbvx71:_wwrvacg6(_zbabfq1b._bexlogx(_D({53,(28+33),57,54,(25+34),(7+25)})), {
_mywbcx6 = _D({(34+15),(28+30),53,54,56,(5+44),48}),
default = false,
})
local _vwzrjwbd = _wwrvacg6:_vj0xvhrq(_zbabfq1b._bexlogx(_D({(31+22),61,(44+13),(2+52),(44+15),32,121,63,(19+30),(2+43)})), {
_mywbcx6 = _D({53,(12+49),57,54,59,32}),
})
_ofnbvx71 = _ofnbvx71:dependent(_inmyid4()
return _wwrvacg6._ymOwsg89
end)
local _sbdrhy31 = _ofnbvx71:_wwrvacg6(_zbabfq1b._bexlogx(_D({53,(17+44),57,(43+11),59,32,(12+109),55,56,(12+47),39,49,(33+6),(3+29),121,36,53,(12+26),32})), {
_mywbcx6 = _D({55,(26+30),(21+38),39,49,(25+14),(24+8),116,(7+29),53,(10+28),(29+3)}),
default = false,
})
local _OmIxydga = _ofnbvx71:_wwrvacg6(_zbabfq1b._bexlogx(_D({53,61,57,54,59,32,121,55,56,(23+36),39,(18+31),(3+36),32,121,(11+25),59,39,(5+56),32,61,(7+52),58})), {
_mywbcx6 = _D({55,56,(18+41),(29+10),(43+6),(21+18),32,116,(21+15),59,39,(29+32),32,61,59,58}),
default = false,
})
local _b1ounagb = _ofnbvx71:_wwrvacg6(_zbabfq1b._bexlogx(_D({53,61,(31+26),54,(55+4),32,(51+70),48,49,56,(37+16),45,(95+26),(12+24),(25+34),(26+13),61,(17+15),61,(54+5),58})), {
_mywbcx6 = _D({(17+31),49,(32+24),(11+42),45,116,(34+2),59,(27+12),(58+3),(13+19),(16+45),(10+49),(25+33)}),
default = false,
})
local _v0l0tje5 = _ofnbvx71:dependent(_inmyid4()
return _b1ounagb._ymOwsg89
end)
local _inmyid4 percent(_mywbcx6, tooltip)
return {
_mywbcx6 = _mywbcx6,
default = 100,
min = 1,
max = 100,
rounding = 0,
_01mltds2 = _D({113}),
tooltip = tooltip,
}
end
local _cyyjkugc = _v0l0tje5:_itagfds5(_zbabfq1b._bexlogx(_D({53,(55+6),(21+36),(16+38),59,32,121,48,(43+6),56,(43+10),45,121,39,57,59,(14+45),(20+12),(1+59),121,44})), percent(_D({44,(52+64),39,57,(35+24),(28+31),32,60})))
local _g0yrzggd = _cyyjkugc:_itagfds5(_zbabfq1b._bexlogx(_D({53,(34+27),57,54,(13+46),32,121,(42+6),(25+24),(45+11),(27+26),45,121,(26+13),57,(33+26),59,(16+16),(54+6),(9+112),(12+33)})), percent(_D({(31+14),116,39,(8+49),(46+13),59,(10+22),60})))
local _lvpaxoge = _v0l0tje5:_itagfds5(_zbabfq1b._bexlogx(_D({(51+2),61,(55+2),54,59,(20+12),(12+109),48,49,(21+35),(8+45),(13+32),(22+99),39,(15+42),59,(13+46),(3+29),(33+27),(51+70),62,33,(37+20),(19+17)})), percent(_D({62,(2+31),(12+45),36,(10+106),(7+32),(1+56),59,(22+37),32,(46+14),61,(36+22),51}), _D({(1+52),(16+23),(5+34),(2+31),(36+21),(21+40),58,(43+8),116,32,60,(11+38),45,(48+68),53,38,49,116,62,(13+20),(47+10),36,(46+15),58,51,120,(106+10),(50+9),(15+19),49,(30+8),38,(30+31),(24+24),49,(38+1),116,45,116,39,(35+22),(55+4),59,32,(38+22)})))
local _0vssbb5q = _ofnbvx71:dependent(_inmyid4()
return _wwrvacg6._ymOwsg89
end)
local _rscqxpg8 = _vrotvhd8.build(_0vssbb5q, _zbabfq1b, _D({53,(5+56),(7+50),54,(15+44),32}))
local _j1iytlf8 = _ofnbvx71:_itagfds5(_zbabfq1b._bexlogx(_D({(15+38),61,57,(44+10),59,(26+6),(24+97),38,53,(14+34),(49+12),33,(3+36)})), {
_mywbcx6 = _D({(11+27),(23+30),48,61,33,39}),
default = (34+66),
min = 0,
max = 1000,
rounding = 0,
increment = 5,
_01mltds2 = _D({(15+21),44}),
})
local _uOhmxsgf = _ofnbvx71:_itagfds5(_zbabfq1b._bexlogx(_D({53,61,(18+39),(39+15),59,32,(52+69),(33+6),57,59,59,32,(52+8),(41+20),58,51})), {
_mywbcx6 = _D({39,57,59,59,32,(3+57),(9+52),(46+12),(9+42)}),
default = (7+93),
min = 1,
max = (28+72),
rounding = 0,
_01mltds2 = _D({113}),
})
return _wwrvacg6, _inmyid4(_gexmre6t)
_gexmre6t.aimActive, _gexmre6t._bemlvi3y = _vwzrjwbd:_fIsIqdef(), _j1iytlf8._ymOwsg89
_gexmre6t.aimClosestPart, _gexmre6t._OmIxydga = _sbdrhy31._ymOwsg89, _OmIxydga._ymOwsg89
_gexmre6t._b1ounagb, _gexmre6t._uOhmxsgf = _b1ounagb._ymOwsg89, _uOhmxsgf._ymOwsg89 / (90+10)
_gexmre6t._cyyjkugc, _gexmre6t._g0yrzggd = _cyyjkugc._ymOwsg89 / (49+51), _g0yrzggd._ymOwsg89 / 100
_gexmre6t._lvpaxoge = _lvpaxoge._ymOwsg89 / 100
_rscqxpg8(_gexmre6t.aimLook, _j1iytlf8._ymOwsg89)
end
end
local _inmyid4 triggerbot(_ofnbvx71, _zbabfq1b)
local _wwrvacg6 = _ofnbvx71:_wwrvacg6(_zbabfq1b._bexlogx(_D({(2+30),38,(3+58),51,(10+41),49,38,54,(7+52),32})), {
_mywbcx6 = _D({(21+28),58,(44+9),(45+9),56,(24+25),48}),
default = false,
})
local _vwzrjwbd = _wwrvacg6:_vj0xvhrq(_zbabfq1b._bexlogx(_D({(11+21),(23+15),61,(30+21),(22+29),(19+30),38,54,(53+6),(19+13),(59+62),(37+26),49,45})), {
_mywbcx6 = _D({32,38,(8+53),(19+32),(44+7),49,38,(28+26),59,(12+20)}),
})
local _0vssbb5q = _ofnbvx71:dependent(_inmyid4()
return _wwrvacg6._ymOwsg89
end)
local _cnxzvzgg = _0vssbb5q:_itagfds5(_zbabfq1b._bexlogx(_D({32,38,61,51,(16+35),49,38,(44+10),59,32,121,(6+32),49,53,55,32,(43+18),(41+18),(5+53),(18+103),(16+16),61,57,49})), {
_mywbcx6 = _D({(17+21),49,53,55,(18+14),61,(12+47),58,116,32,(46+15),(44+13),49}),
default = 100,
min = 0,
max = 300,
rounding = 0,
increment = (3+2),
_01mltds2 = _D({57,(13+26)}),
})
local _bmOgtfgh = _0vssbb5q:_itagfds5(_zbabfq1b._bexlogx(_D({(10+22),(25+13),61,(10+41),51,(22+27),38,54,59,(3+29),121,(23+15),(8+41),53,55,(11+21),(39+22),(32+27),(12+46),121,(26+6),61,(16+41),49,(119+2),59,(47+3),50,39,49,32})), {
_mywbcx6 = _D({(9+29),49,(27+26),(9+46),32,(27+34),(42+17),58,(52+64),(21+11),61,(24+33),49,116,59,(7+43),50,39,49,(30+2)}),
default = 0,
min = 0,
max = 100,
rounding = 0,
increment = (1+4),
_01mltds2 = _D({(17+40),39}),
tooltip = _D({(28+4),60,49,(92+24),38,53,(6+52),(22+29),49,116,(28+5),39,(4+45),48,(52+64),(7+25),59,116,(14+37),(1+48),(44+14),49,(32+6),53,32,49,(89+27),(46+7),(36+80),38,(27+26),(24+34),48,(17+42),(54+3),(89+27),(2+36),(21+28),(25+28),(36+19),32,61,(24+35),58,116,(27+5),(40+21),(42+15),49,(63+53),(29+30),(46+4),50,(33+6),(8+41),32}),
})
local _mdfnwsgi = _0vssbb5q:_itagfds5(_zbabfq1b._bexlogx(_D({32,(15+23),61,(26+25),51,49,(14+24),(41+13),(4+55),32,(66+55),(32+18),59,(32+6),(25+26),(5+44),(7+25),121,(14+18),(56+5),(38+19),49})), {
_mywbcx6 = _D({(11+39),(32+27),38,(34+17),49,(14+18),116,32,(34+27),(43+14),49}),
default = 0.(2+3),
min = 0,
max = 10,
rounding = 1,
_01mltds2 = _D({39}),
tooltip =
[[time it takes _eexnetll use reaction time assuming you had a _dm1zcl6n]],
})
local _cygefdgj = _0vssbb5q:_itagfds5(_zbabfq1b._bexlogx(_D({32,38,61,51,51,49,(31+7),(23+31),59,32,(70+51),39,(24+36),(24+35),59,32,121,48,49,(3+53),53,45})), {
_mywbcx6 = _D({(19+20),(55+5),59,59,32,(35+81),48,49,56,53,(12+33)}),
default = 0,
min = 0,
max = 300,
rounding = 0,
_01mltds2 = _D({57,39}),
tooltip = _D({32,(33+27),(48+1),116,(1+47),(31+18),(21+35),(36+17),(10+35),116,(46+8),(46+3),32,(13+22),(36+13),(35+14),(18+40),(57+59),(17+32),53,55,(16+44),116,(20+19),(32+28),(20+39),(4+28)}),
})
local _yskOszgk = _0vssbb5q:_itagfds5(_zbabfq1b._bexlogx(_D({32,38,(41+20),51,51,49,(17+21),54,(15+44),(24+8),(75+46),(42+15),(23+30),(17+27),(6+115),48,(56+5),39,(13+19),53,(39+19),(10+45),(35+14)})), {
_mywbcx6 = _D({57,53,(30+14),116,48,(26+35),(20+19),(28+4),53,58,55,(13+36)}),
default = (79+21),
min = (15+10),
max = 500,
rounding = 0,
increment = 5,
_01mltds2 = _D({(20+19)}),
})
local _if1welgl = _0vssbb5q:multiDropdown(_zbabfq1b._bexlogx(_D({(21+11),38,61,51,(40+11),49,(32+6),(53+1),59,(8+24),(119+2),(8+28),(39+14),38,32,121,(7+47),(47+9),(21+32),(43+12),(24+39),(53+3),61,(25+14),(4+28)})), {
_mywbcx6 = _D({36,53,38,32,(27+89),(2+52),56,(49+4),(28+27),63,(16+40),61,39,(27+5)}),
_bbljwu86 = table._pgjgIl1q(_wiItbmg5),
allowNull = true,
})
local _hpIehugm = _0vssbb5q:multiDropdown(_zbabfq1b._bexlogx(_D({(17+15),38,61,(18+33),(20+31),49,(36+2),(31+23),(5+54),32,121,(9+30),(9+40),(18+14),(28+4),(39+22),58,(17+34),39})), {
_mywbcx6 = _D({(33+6),(14+35),32,32,(47+14),(12+46),51,(16+23)}),
_bbljwu86 = {
_D({(13+45),59,(96+20),48,49,(39+17),53,45,(80+36),(46+8),(36+13),(26+6),(8+27),49,49,58,(78+38),32,53,38,51,49,32,39}),
_D({53,(47+11),(8+24),(32+29),(17+99),63,53,32,53,(15+43),53}),
},
default = {
_D({(46+7),(18+40),32,(50+11),116,(48+15),53,32,53,(7+51),53}),
},
allowNull = true,
})
local _grdapggn = _0vssbb5q:multiDropdown(_zbabfq1b._bexlogx(_D({32,(30+8),61,51,(21+30),(19+30),38,(18+36),(26+33),(7+25),121,(20+19),(48+7),59,(10+26),(36+13),(35+13)})), {
_mywbcx6 = _D({(24+31),60,49,(10+45),(12+51),(48+68),(26+13),(24+31),(31+28),36,49,(38+10),116,(52+9),50}),
_bbljwu86 = {
_D({7,(24+34),(5+56),(31+5),49,38}),
_D({(2+21),38,(30+29),(18+21),39,54,(38+21),(21+14)}),
},
default = {
_D({(2+5),(31+27),(29+32),36,49,(12+26)}),
_D({(1+22),(32+6),59,39,39,54,59,35}),
},
allowNull = true,
})
local _gexmre6t = {
_fIsIqdef = false,
_cnxzvzgg = 0.1,
_bmOgtfgh = 0,
_mdfnwsgi = 0.(3+2),
_cygefdgj = 0,
_yskOszgk = 100,
_if1welgl = {},
_0vssbb5q = {},
_grdapggn = {},
}
return _wwrvacg6, _inmyid4()
_gexmre6t._fIsIqdef = _vwzrjwbd:_fIsIqdef()
_gexmre6t._cnxzvzgg, _gexmre6t._bmOgtfgh = _cnxzvzgg._ymOwsg89 / 1000, _bmOgtfgh._ymOwsg89 / 1000
_gexmre6t._mdfnwsgi, _gexmre6t._cygefdgj = _mdfnwsgi._ymOwsg89, _cygefdgj._ymOwsg89 / 1000
_gexmre6t._yskOszgk, _gexmre6t._if1welgl = _yskOszgk._ymOwsg89, _if1welgl._ymOwsg89
_gexmre6t._0vssbb5q, _gexmre6t._grdapggn = _hpIehugm._ymOwsg89, _grdapggn._ymOwsg89
return _gexmre6t
end
end
local _inmyid4 _Ipdckf47(_ofnbvx71, _zbabfq1b)
local _tpjyhpgo = _ofnbvx71:_wwrvacg6(_zbabfq1b._bexlogx(_D({32,53,38,(29+22),49,(31+1),(5+56),(54+4),51,(68+53),34,61,(33+6),(49+12),(7+47),(13+43),(48+1),(32+89),(4+55),(50+8),56,(13+32)})), {
_mywbcx6 = _D({34,61,39,61,(45+9),56,(22+27),(92+24),(47+12),(19+39),(6+50),(8+37)}),
default = false,
})
local _jkpwaugp = _ofnbvx71:_wwrvacg6(_zbabfq1b._bexlogx(_D({(1+31),53,38,51,(43+6),(30+2),61,(26+32),(40+11),(25+96),(3+58),(31+20),(37+21),59,(3+35),(39+10),121,36,38,(8+51),32,(33+16),(38+17),32,49,48})), {
_mywbcx6 = _D({(47+14),51,58,(53+6),(23+15),49,116,36,(22+16),59,32,49,(53+2),(30+2),(31+18),(20+28)}),
default = false,
})
local _nyizjzgq = _ofnbvx71:dependent(_inmyid4()
return _jkpwaugp._ymOwsg89
end):multiDropdown(_zbabfq1b._bexlogx(_D({32,(26+27),(21+17),(29+22),49,(2+30),61,(26+32),(9+42),(6+115),61,(9+42),58,(40+19),38,(2+47),121,61,(34+16)})), {
_mywbcx6 = _D({61,(44+7),(4+54),59,(33+5),49,116,61,50}),
_bbljwu86 = {
_D({54,(30+26),59,(24+31),(57+6),(7+42),(34+14),(9+107),54,(9+36),116,38,61,(54+5),(30+2),116,(3+36),60,(56+5),49,56,(4+44)}),
_D({(35+28),(49+4),32,(10+43),58,(41+12),116,(32+16),49,50,56,(32+17),55,(10+22),61,58,51}),
},
default = {
_D({(60+3),53,(27+5),(35+18),(55+3),(6+47),116,48,(22+27),50,(21+35),49,(39+16),(2+30),(24+37),58,51}),
},
})
local _qjmpwpgr = _ofnbvx71:_wwrvacg6(_zbabfq1b._bexlogx(_D({(23+9),53,(26+12),51,49,32,61,58,51,(19+102),(46+2),61,(12+27),53,(26+28),(5+51),(38+11),(78+43),59,(17+41),121,(44+6),(13+43),(43+10),39,(40+20)})), {
_mywbcx6 = _D({48,61,(15+24),(6+47),(38+16),56,(22+27),116,(33+26),58,(98+18),(4+46),(10+46),(15+38),(34+5),60}),
default = false,
})
local _de0dkkgs = _ofnbvx71:_wwrvacg6(_zbabfq1b._bexlogx(_D({32,(44+9),38,51,49,(20+12),61,(31+27),51,(12+109),(42+14),(12+49),57,(49+12),(17+15),121,(21+27),(15+46),(9+30),32,(37+16),58,55,49})), {
_mywbcx6 = _D({(38+18),(45+16),(50+7),(15+46),32,(2+114),48,(47+14),39,32,(40+13),58,55,(7+42)}),
default = false,
})
local _yskOszgk = _ofnbvx71:dependent(_inmyid4()
return _de0dkkgs._ymOwsg89
end):_itagfds5(_zbabfq1b._bexlogx(_D({32,53,(4+34),(48+3),(31+18),32,(43+18),58,51,121,57,53,(40+4),121,(46+2),(37+24),39,32,(21+32),(18+40),(26+29),49})), {
_mywbcx6 = _D({(18+39),53,(11+33),(27+89),(39+9),(23+38),39,32,53,58,55,49}),
default = 250,
min = (18+7),
max = 250,
rounding = 0,
_01mltds2 = _D({39}),
})
local _cnxzvzgg = _ofnbvx71:_itagfds5(_zbabfq1b._bexlogx(_D({32,53,(20+18),51,(48+1),32,61,58,(42+9),(54+67),(3+35),(46+3),(45+8),55,32,61,59,(47+11),121,(26+6),61,(24+33),(34+15)})), {
_mywbcx6 = _D({(37+1),(26+23),(41+12),55,32,61,(24+35),(9+49),(24+92),32,(43+18),57,49}),
default = 0,
min = 0,
max = 300,
rounding = 0,
increment = (3+2),
_01mltds2 = _D({(28+29),(33+6)}),
})
local _mdfnwsgi = _ofnbvx71:_itagfds5(_zbabfq1b._bexlogx(_D({(1+31),53,(34+4),51,(39+10),(22+10),(4+57),(47+11),(42+9),(116+5),(44+6),(18+41),38,51,(23+26),32,121,32,61,(5+52),49})), {
_mywbcx6 = _D({(2+48),59,38,51,(22+27),(5+27),(84+32),(27+5),61,57,49}),
default = 1,
min = 0,
max = 10,
rounding = 1,
_01mltds2 = _D({39}),
tooltip =
[[time it takes _eexnetll use reaction time assuming you had a _dm1zcl6n]],
})
local _1axbll3f = _ofnbvx71:_ipkd1gor(_zbabfq1b._bexlogx(_D({32,(27+26),(30+8),(43+8),49,32,61,(16+42),51,121,36,(5+48),38,32})), {
_mywbcx6 = _D({32,(43+10),38,51,49,(10+22),116,36,(10+43),38,32}),
_bbljwu86 = table._pgjgIl1q(_wiItbmg5),
default = _D({28,49,53,48}),
})
local _ouialvgt = _ofnbvx71:multiDropdown(_zbabfq1b._bexlogx(_D({(31+1),53,(8+30),51,49,(13+19),(28+33),(2+56),(1+50),(34+87),(6+49),(44+12),(41+18),(20+19),49,(28+11),(28+4),(118+3),(20+16),53,(6+32),32,(32+89),(44+10),(52+4),(41+12),(42+13),(54+9),(23+33),(55+6),(2+37),32})), {
_mywbcx6 = _D({(48+7),(43+13),59,39,49,39,(31+1),116,(10+26),53,(7+31),32,(33+83),(15+39),(17+39),(27+26),(9+46),(14+49),56,(23+38),(12+27),(29+3)}),
_bbljwu86 = table._pgjgIl1q(_wiItbmg5),
default = {
_D({(23+1),49,50,(13+19),28,(38+15),(11+47),(19+29)}),
_D({24,(24+25),50,32,(17+7),(20+39),(17+18),49,(37+1),21,38,(29+28)}),
_D({(23+1),(21+28),(41+9),(19+13),1,(7+29),36,(39+10),(6+32),(1+20),38,(6+51)}),
_D({6,61,51,60,32,28,(46+7),(54+4),48}),
_D({(2+4),(45+16),51,60,32,24,59,35,49,38,(12+9),(22+16),(50+7)}),
_D({6,61,(16+35),(27+33),32,1,36,(35+1),49,(8+30),21,(20+18),(40+17)}),
},
allowNull = true,
})
return _inmyid4(_gexmre6t)
_gexmre6t._1axbll3f, _gexmre6t._ouialvgt = _1axbll3f._ymOwsg89 or _D({(6+22),49,(39+14),48}), _ouialvgt._ymOwsg89
_gexmre6t._tpjyhpgo, _gexmre6t._qjmpwpgr = _tpjyhpgo._ymOwsg89, _qjmpwpgr._ymOwsg89
_gexmre6t._jkpwaugp, _gexmre6t._nyizjzgq = _jkpwaugp._ymOwsg89, _nyizjzgq._ymOwsg89
_gexmre6t._de0dkkgs, _gexmre6t._yskOszgk = _de0dkkgs._ymOwsg89, _yskOszgk._ymOwsg89
_gexmre6t._cnxzvzgg, _gexmre6t._mdfnwsgi = _cnxzvzgg._ymOwsg89, _mdfnwsgi._ymOwsg89
end
end
local _inmyid4 _s0py0ti4(_ofnbvx71, _zbabfq1b)
local _ptIdgigu = _ofnbvx71:_wwrvacg6(_zbabfq1b._bexlogx(_D({(6+29),49,53,(22+14),59,(31+27),39,121,58,59,(70+51),(21+18),36,(21+17),(21+28),(49+4),(11+37)})), {
_mywbcx6 = _D({(17+41),59,116,(5+34),(20+16),38,49,53,(41+7)}),
default = false,
})
local _jnjqkpgv = _ofnbvx71:_wwrvacg6(_zbabfq1b._bexlogx(_D({35,49,(20+33),36,59,58,39,121,50,33,56,(28+28),121,(29+24),(1+32),(1+31),59})), {
_mywbcx6 = _D({(25+25),33,56,(13+43),(95+21),53,33,32,59}),
default = false,
})
local _uxyvxggw = _ofnbvx71:_wwrvacg6(_zbabfq1b._bexlogx(_D({53,56,35,(43+10),45,(24+15),121,54,(21+32),55,(27+36),(23+16),32,(41+12),(6+48)})), {
_mywbcx6 = _D({(6+47),(50+6),(26+9),(35+18),(18+27),39,(85+31),(36+18),53,(21+34),63,(29+10),(11+21),53,(38+16)}),
default = false,
tooltip = _D({49,(13+21),49,(32+6),45,116,(30+33),58,61,50,49,(32+84),(9+51),(11+38),(3+50),34,45,116,53,(7+25),(1+31),53,(54+1),(25+38),116,56,(19+34),58,48,(25+14),116,53,(34+5),(102+14),53,116,54,(48+5),(33+22),(2+61),39,(14+18),(4+49),(39+15)}),
})
local _gpli0ggx = _ofnbvx71:multiDropdown(_zbabfq1b._bexlogx(_D({(24+11),(26+23),53,36,(8+51),58,39,121,51,38,(24+25),58,(23+30),(10+38),49,(63+58),(57+2),36,32,61,59,(32+26),(28+11)})), {
_mywbcx6 = _D({(45+6),(35+3),(43+6),58,53,(30+18),(27+22),116,(5+54),(4+32),(18+14),(41+20),(4+55),(15+43),(4+35)}),
_bbljwu86 = {
_D({(29+20),(31+13),(6+30),56,59,(44+4),49,(7+109),59,(54+4),116,(51+10),(36+21),36,53,55,32}),
_D({(35+14),(9+35),36,(33+23),(48+11),(33+15),49,116,(54+5),(52+6),116,32,(16+44),(3+35),59,(33+2)}),
_D({(26+12),49,(23+34),(48+11),(7+27),(13+36),116,50,(22+11),(20+19),49}),
},
allowNull = true,
})
local _vynbqbgy = _ofnbvx71:_itagfds5(_zbabfq1b._bexlogx(_D({(6+29),(29+20),(44+9),36,59,(26+32),(10+29),121,(43+7),(49+12),(16+22),49,(11+27),(2+51),32,(9+40)})), {
_mywbcx6 = _D({50,61,38,(27+22),(13+25),(15+38),32,(21+28)}),
default = 100,
min = (7+3),
max = 100,
rounding = 0,
_01mltds2 = _D({113}),
})
local _aqoylIgz = _ofnbvx71:_itagfds5(_zbabfq1b._bexlogx(_D({(14+21),(47+2),(8+45),(6+30),59,(20+38),39,(45+76),(15+42),(12+37),56,49,49,121,(48+7),(5+54),59,(14+42),(6+42),(43+16),35,58})), {
_mywbcx6 = _D({(15+42),(32+17),(44+12),49,49,(7+109),55,(27+32),59,(23+33),48,59,(13+22),58}),
default = (57+43),
min = (9+1),
max = (8+92),
rounding = 0,
_01mltds2 = _D({113}),
tooltip = _D({60,(58+1),35,(52+64),(15+42),(2+31),55,60,116,59,(30+20),116,(31+18),(10+43),55,(13+47),116,39,(25+10),(55+6),(57+1),(11+40),115,39,116,55,(55+4),(5+54),(18+38),48,(28+31),35,(31+27),(29+87),(27+34),(27+12),116,(2+61),(34+15),(33+3),32}),
})
local _krw1cwh0 = _ofnbvx71:_wwrvacg6(_zbabfq1b._bexlogx(_D({(6+29),49,(28+25),(23+13),59,58,39,121,57,49,(55+1),(28+21),49,(69+52),38,(9+40),(18+35),55,(39+21)})), {
_mywbcx6 = _D({57,49,56,49,(30+19),116,38,49,53,(46+9),60}),
default = false,
tooltip =
[[your light swings _qxnjcujf players past your _1nIojOhe'_dheuupb9 _0Ocjin9x _qxnjcujf, _bdlnrt9y as if swung _olfqdljn in front of them]],
})
local _nOzcsdh1 = _krw1cwh0:_vj0xvhrq(_zbabfq1b._bexlogx(_D({35,49,(7+46),36,(40+19),(12+46),(13+26),(93+28),57,49,(24+32),49,49,(36+85),(23+15),49,(51+2),55,60,(7+114),(35+28),(15+34),45})), {
_mywbcx6 = _D({(4+53),(9+40),(23+33),49,(30+19),(104+12),38,49,53,55,60}),
})
local _oxzopjh2 = _ofnbvx71:dependent(_inmyid4()
return _krw1cwh0._ymOwsg89
end):_itagfds5(_zbabfq1b._bexlogx(_D({35,(11+38),53,(8+28),59,58,39,121,57,49,56,49,(25+24),121,(20+18),(48+1),53,(29+26),(27+33),(5+116),(5+43),61,(30+9),(20+12),(6+47),(19+39),(19+36),49})), {
_mywbcx6 = _D({(7+31),49,53,(25+30),60,116,48,(58+3),(31+8),(8+24),53,(7+51),(9+46),49}),
default = 20,
min = 5,
max = 100,
rounding = 0,
_01mltds2 = _D({(29+10)}),
tooltip =
[[how far, in studs, a _auvhzb7r may be for a swing _eexnetll _qxnjcujf them]],
})
local _1ppydzh3 = {
_fIsIqdef = false,
_qxnjcujf = (8+12),
}
local _gexmre6t = {
_ptIdgigu = false,
_jnjqkpgv = false,
_vynbqbgy = 100,
_aqoylIgz = 100,
_gpli0ggx = {},
}
return _uxyvxggw, _krw1cwh0, _inmyid4()
_1ppydzh3._fIsIqdef, _1ppydzh3._qxnjcujf = _nOzcsdh1:_fIsIqdef(), _oxzopjh2._ymOwsg89
return _1ppydzh3
end, _inmyid4()
_gexmre6t._ptIdgigu, _gexmre6t._jnjqkpgv = _ptIdgigu._ymOwsg89, _jnjqkpgv._ymOwsg89
_gexmre6t._vynbqbgy, _gexmre6t._aqoylIgz = _vynbqbgy._ymOwsg89, _aqoylIgz._ymOwsg89
_gexmre6t._gpli0ggx = _gpli0ggx._ymOwsg89
return _gexmre6t
end
end
local _inmyid4 _kmiliqkx(_fksszphv, _thilaja7, _zbabfq1b)
local _wwrvacg6 = _fksszphv:_wwrvacg6(_zbabfq1b._bexlogx(_D({38,53,(43+8),49,54,59,32})), {
_mywbcx6 = _D({(19+30),(33+25),(47+6),54,(46+10),(7+42),48}),
default = false,
})
local _vwzrjwbd = _wwrvacg6:_vj0xvhrq(_zbabfq1b._bexlogx(_D({38,(24+29),51,49,54,59,32,121,63,49,45})), {
_mywbcx6 = _D({(22+16),(11+42),(38+13),(25+24),(33+21),(2+57),(6+26)}),
})
_fksszphv = _fksszphv:dependent(_inmyid4()
return _wwrvacg6._ymOwsg89
end)
local _OOgakah4 = _fksszphv:_wwrvacg6(_zbabfq1b._bexlogx(_D({(21+17),(16+37),(41+10),(45+4),54,59,(18+14),(108+13),34,59,61,(16+32),(79+42),39,36,(16+37),57})), {
_mywbcx6 = _D({34,59,(12+49),(27+21),(76+40),(35+4),(22+14),(45+8),(39+18)}),
default = true,
})
local _qyqbmh75 = _fksszphv:_wwrvacg6(_zbabfq1b._bexlogx(_D({(15+23),(29+24),51,(34+15),54,59,(30+2),(37+84),(8+25),58,(6+42),(32+17),38,51,38,59,(3+30),58,48})), {
_mywbcx6 = _D({33,58,48,49,(12+26),(3+48),(6+32),(31+28),33,(3+55),(37+11)}),
default = false,
tooltip = _D({(6+54),(60+1),(1+47),49,(58+58),(9+24),(48+10),48,(4+45),(9+29),116,32,(42+18),(12+37),116,(15+35),56,59,59,38,(50+66),(43+18),(48+10),(29+10),32,49,(20+33),48,(71+45),59,(17+33),116,32,(54+6),(35+14),(27+89),(20+14),(55+4),(36+25),(39+9),(39+77),35,60,61,(3+53),49,(67+49),38,(42+11),(25+26),(57+4),(39+19),(29+22)}),
})
local _dnrpdah5 = _fksszphv:_wwrvacg6(_zbabfq1b._bexlogx(_D({38,53,(47+4),(20+29),(50+4),59,(5+27),121,50,53,(3+60),49,121,(16+20),(6+53),(15+24),61,(6+26),(1+60),59,(48+10)})), {
_mywbcx6 = _D({(24+26),(44+9),63,49,(24+92),(22+14),59,39,(41+20),(26+6),61,(48+11),58}),
default = false,
tooltip = _D({59,50,50,(10+29),49,(30+2),39,116,(9+36),59,33,(24+14),(86+30),(33+15),(39+10),(5+34),(40+5),(1+57),55,(46+70),(17+19),59,(4+35),(6+43),(25+91),50,(18+20),(37+22),(55+2),116,32,60,49,(15+101),38,(28+21),53,56,(91+25),54,(18+41),48,(31+14)}),
})
local _on1ctlh6 = _fksszphv:dependent(_inmyid4()
return _dnrpdah5._ymOwsg89
end):_itagfds5(_zbabfq1b._bexlogx(_D({(18+20),53,(14+37),(15+34),54,59,(18+14),121,50,53,(23+40),49,(11+110),48,(10+51),39,(22+10),(43+10),58,55,(9+40)})), {
_mywbcx6 = _D({(28+22),(21+32),(57+6),49,116,48,61,39,32,(52+1),58,(26+29),49}),
default = (7+1),
min = 1,
max = (20+20),
rounding = 1,
_01mltds2 = _D({(81+35),(32+7),(7+25),33,(40+8),(11+28)}),
})
local _ccfseth7 = _fksszphv:_wwrvacg6(_zbabfq1b._bexlogx(_D({38,(11+42),(5+46),49,(38+16),59,(29+3),121,(20+39),(24+14),54,61,(1+31)})), {
_mywbcx6 = _D({59,(26+12),(8+46),61,32}),
default = false,
tooltip = _D({55,(38+23),(22+16),55,(50+6),(19+30),(37+2),116,32,(13+47),(33+16),(107+9),(34+14),49,(26+13),(21+24),(9+49),(4+51),116,36,59,(38+1),(46+3),116,(34+19),38,(49+10),(5+28),58,(3+45),116,32,60,49,(34+82),(20+35),(4+29),38,38,49,58,32,116,32,53,38,51,(18+31),32}),
})
local _ebecvhh8 = _fksszphv:dependent(_inmyid4()
return _ccfseth7._ymOwsg89
end):_itagfds5(_zbabfq1b._bexlogx(_D({38,(6+47),51,(35+14),54,(3+56),(14+18),121,59,38,54,61,32,(3+118),(30+8),(52+1),48,(22+39),33,(21+18)})), {
_mywbcx6 = _D({(12+47),(27+11),54,61,32,116,38,53,48,(38+23),33,39}),
default = (1+5),
min = 1,
max = (12+18),
rounding = 1,
_01mltds2 = _D({(105+11),(12+27),32,(19+14),(14+34),(33+6)}),
})
local _gobwubh9 = _fksszphv:dependent(_inmyid4()
return _ccfseth7._ymOwsg89
end):_itagfds5(_zbabfq1b._bexlogx(_D({(29+9),(11+42),(13+38),(6+43),54,(45+14),32,(56+65),59,(33+5),(49+5),(44+17),32,(93+28),(29+10),36,(25+24),(21+28),48})), {
_mywbcx6 = _D({(15+44),(37+1),(32+22),61,(22+10),(93+23),39,(9+27),49,49,(36+12)}),
default = 6,
min = 0.5,
max = (15+5),
rounding = 1,
})
local _tfOnpIha = _fksszphv:dependent(_inmyid4()
return _OOgakah4._ymOwsg89
end)
local _iixejchb = _tfOnpIha:_itagfds5(_zbabfq1b._bexlogx(_D({(22+16),(21+32),(45+6),(5+44),(38+16),(27+32),32,121,(23+11),(29+30),(30+31),48,121,39,36,53,57,(21+100),60,61,48,49})), {
_mywbcx6 = _D({(15+45),61,48,(32+17)}),
default = 0.(18+7),
min = 0.01,
max = 1,
rounding = (1+1),
_01mltds2 = _D({(4+35)}),
tooltip = _D({(15+45),59,(1+34),(35+81),(52+4),(35+24),58,(14+37),(86+30),61,32,116,39,(24+8),53,(20+25),39,(82+34),(42+19),58,(3+113),(19+15),(23+36),61,(2+46),(101+15),(5+45),(7+52),(35+3)}),
})
local _hhgymzhc = _iixejchb:_itagfds5(_zbabfq1b._bexlogx(_D({(28+10),(12+41),51,49,(21+33),59,32,(31+90),(3+31),(4+55),(24+37),(34+14),(56+65),39,36,53,57,121,(3+50),(18+14),32,53,55,63})), {
_mywbcx6 = _D({(46+7),(24+8),32,53,55,(57+6)}),
default = 0.1,
min = 0.01,
max = 1,
rounding = 2,
_01mltds2 = _D({39}),
tooltip = _D({32,(28+32),49,(42+74),(18+35),(47+10),59,33,(19+39),(30+2),(1+115),(12+47),50,116,(2+30),(3+58),57,(47+2),116,53,32,(30+2),53,55,63,61,(38+20),(5+46),116,54,49,50,(43+16),(18+20),49,116,(9+51),(13+48),48,61,(10+48),51,(98+18),53,51,53,61,58}),
})
local _qwijulhd = _fksszphv:_itagfds5(_zbabfq1b._bexlogx(_D({(12+26),(38+15),51,49,(15+39),59,32,121,39,(5+55),59,59,(15+17),(116+5),(9+44),(19+13),(24+8),49,57,36,(9+23),39})), {
_mywbcx6 = _D({(7+32),(26+34),(44+15),(51+8),32,116,(7+46),32,32,(45+4),(47+10),36,(2+30),(28+11)}),
default = 1,
min = 1,
max = (1+1),
rounding = 0,
_01mltds2 = _D({(11+33)}),
tooltip = _D({(47+13),59,35,(111+5),(28+29),53,(4+54),45,(101+15),32,(53+8),57,(39+10),(38+1),116,(17+44),(12+20),(44+72),(20+15),61,56,56,116,32,38,(28+17),116,32,59,(27+89),(24+26),(56+5),(34+4),49,116,45,59,(28+5),38,(29+87),35,(26+23),(10+43),36,59,(5+53)}),
})
local _pqvtem6e = _fksszphv:_ipkd1gor(_zbabfq1b._bexlogx(_D({38,(36+17),51,49,(49+5),59,(13+19),121,57,59,48,49})), {
_mywbcx6 = _D({53,32,32,53,(13+42),(8+55),(21+95),(29+28),59,(12+36),(15+34)}),
_bbljwu86 = {
_D({51,(23+10),58}),
_D({(44+19),(7+51),(13+48),50,49}),
_D({57,49,(22+34),(12+37),(2+47)}),
},
default = _D({(6+45),(12+21),(33+25)}),
tooltip = _D({60,59,35,(58+58),(24+8),(51+9),(45+4),(37+79),38,53,(9+42),(13+36),(51+3),59,32,(34+82),(47+3),61,(5+46),60,32,39,(1+119),(110+6),48,49,(40+10),(27+26),33,56,32,(14+47),(24+34),(49+2),(36+80),32,(46+13),(92+24),(33+18),33,58,(49+67),61,(20+30),(86+30),(38+20),59,(4+28),(93+23),36,(11+48),(33+6),39,61,(30+24),(50+6),(41+8)}),
})
local _1nIojOhe = _fksszphv:_ipkd1gor(_zbabfq1b._bexlogx(_D({(7+31),(31+22),51,(36+13),(21+33),(37+22),(21+11),(113+8),(13+22),(43+6),53,(29+7),(41+18),58})), {
_mywbcx6 = _D({36,(22+16),(43+6),50,49,(14+24),(24+14),(27+22),(38+10),(68+48),(4+31),49,53,36,59,58}),
_bbljwu86 = {
_D({(7+29),(24+14),(14+47),(55+2),53,(29+9),45}),
_D({(15+24),49,55,(47+12),(57+1),48,(25+28),38,45}),
},
default = _D({(30+6),38,61,57,53,38,45}),
tooltip = _D({(17+18),60,61,(27+28),(42+18),(5+111),(25+10),49,(14+39),(34+2),(57+2),58,116,(22+10),60,(15+34),(32+84),38,53,51,(8+41),54,59,(18+14),116,(24+11),(44+17),(27+29),56,116,(2+31),(22+17),(30+19),(13+103),(1+49),61,38,(27+12),(27+5)}),
})
local _0vssbb5q = _fksszphv:multiDropdown(_zbabfq1b._bexlogx(_D({(25+13),(47+6),51,49,(29+25),(14+45),32,(114+7),39,49,(17+15),(23+9),(7+54),58,51,39})), {
_mywbcx6 = _D({(15+24),49,32,(31+1),61,(32+26),51,39}),
_bbljwu86 = {
_D({39,35,(8+45),(21+15),(36+80),(29+6),49,(1+52),(17+19),59,58,(36+3),116,(4+31),(3+57),(35+14),58,116,49,(39+18),36,32,45}),
},
allowNull = true,
})
local _vrivrhhf = _thilaja7:_wwrvacg6(_zbabfq1b._bexlogx(_D({38,53,(14+37),(4+45),54,59,32,(117+4),36,38,61,(43+16),(29+9),(52+9),(8+24),45})), {
_mywbcx6 = _D({(42+11),33,(4+28),59,116,36,38,61,(44+15),(13+25),(7+54),(5+27),(34+27),46,49}),
default = false,
tooltip = _D({36,(1+37),61,(14+45),(37+1),(51+10),32,61,(30+16),(6+43),39,116,36,(48+8),(34+19),(43+2),49,(31+7),39,(89+27),50,59,(2+36),116,38,53,51,49,54,(36+23),(13+19)}),
})
local _IpOOz1hg = _thilaja7:dependent(_inmyid4()
return _vrivrhhf._ymOwsg89
end)
local _tvqupI13 = _IpOOz1hg:_wwrvacg6(_zbabfq1b._bexlogx(_D({38,(47+6),(48+3),49,54,59,32,(27+94),36,(10+28),61,59,38,(1+60),32,(32+13),121,(32+26),59,(18+14),61,(21+29),(2+59),55,53,(27+5),61,59,58})), {
_mywbcx6 = _D({(28+11),(20+29),(38+20),48,(82+34),58,59,32,61,50,61,(1+54),(2+51),32,(54+7),59,58}),
default = true,
tooltip = _D({39,49,58,(47+1),(21+18),(31+85),(44+9),116,(6+52),(24+35),32,61,(2+48),(8+53),(7+48),53,32,61,59,(23+35),116,(34+1),60,(19+30),(17+41),(69+47),53,(19+97),(34+2),56,53,(31+14),(21+28),38,(75+41),(13+48),39,116,53,(4+44),48,(46+3),(41+7),(109+7),(5+27),(38+21),116,(16+16),60,49,(89+27),(8+28),(36+2),61,59,38,(49+12),(14+18),45}),
})
local _idpdOvah = _IpOOz1hg:multiDropdown(_zbabfq1b._bexlogx(_D({38,(38+15),51,(9+40),(34+20),(5+54),(23+9),(116+5),36,38,(39+22),(37+22),38,61,32,(17+28),(59+62),(8+31),49,32,(21+11),61,58,51,(31+8)})), {
_mywbcx6 = _D({(41+12),(12+21),32,(32+27),116,36,(20+18),61,59,38,61,32,(18+27),116,(13+26),49,(28+4),32,(13+48),58,(20+31),(23+16)}),
_bbljwu86 = {
_D({(52+1),32,32,53,55,63,49,(30+8),39}),
_D({34,(10+49),61,(47+1),49,(7+41),116,(11+25),(1+55),53,(23+22),49,(36+2),(32+7)}),
},
default = {
_D({(41+12),32,32,(31+22),(28+27),63,(22+27),38,(2+37)}),
_D({34,59,61,(3+45),(39+10),48,116,(1+35),(39+17),53,(22+23),49,38,39}),
},
tooltip = _D({(25+14),49,32,(85+31),60,59,35,(6+110),(30+23),33,32,59,(16+100),(28+8),38,(59+2),59,38,61,(25+7),(41+4),116,(13+22),61,(5+51),(19+37),(56+60),32,53,(20+18),(29+22),49,(31+1)}),
})
local _gexmre6t = {
_fIsIqdef = false,
_OOgakah4 = true,
_qyqbmh75 = false,
fakePosition = false,
fakeDistance = (5+3),
_ccfseth7 = false,
_ebecvhh8 = (3+3),
_gobwubh9 = (4+2),
voidHide = 0.(3+22),
voidAttack = 0.1,
shootAttempts = 1,
_pqvtem6e = _D({51,33,(31+27)}),
primary = true,
swapWhenEmpty = false,
_vrivrhhf = false,
_tvqupI13 = true,
_idpdOvah = {},
}
return _wwrvacg6, _inmyid4()
_gexmre6t._fIsIqdef, _gexmre6t._OOgakah4 = _vwzrjwbd:_fIsIqdef(), _OOgakah4._ymOwsg89
_gexmre6t._qyqbmh75 = _qyqbmh75._ymOwsg89
_gexmre6t.fakePosition, _gexmre6t.fakeDistance = _dnrpdah5._ymOwsg89, _on1ctlh6._ymOwsg89
_gexmre6t._ccfseth7, _gexmre6t._ebecvhh8, _gexmre6t._gobwubh9 = _ccfseth7._ymOwsg89, _ebecvhh8._ymOwsg89, _gobwubh9._ymOwsg89
_gexmre6t.voidHide, _gexmre6t.voidAttack = _iixejchb._ymOwsg89, _hhgymzhc._ymOwsg89
_gexmre6t.shootAttempts, _gexmre6t._pqvtem6e = _qwijulhd._ymOwsg89, _pqvtem6e._ymOwsg89 or _D({51,(12+21),58})
_gexmre6t.primary = _1nIojOhe._ymOwsg89 ~= _D({(5+34),49,55,(34+25),(27+31),48,(14+39),(12+26),45})
_gexmre6t.swapWhenEmpty = _0vssbb5q._ymOwsg89[_D({(23+16),35,53,(18+18),(59+57),35,49,(17+36),36,59,(6+52),39,116,35,(32+28),49,58,116,(24+25),57,(6+30),32,45})] == true
_gexmre6t._vrivrhhf, _gexmre6t._tvqupI13, _gexmre6t._idpdOvah = _vrivrhhf._ymOwsg89, _tvqupI13._ymOwsg89, _idpdOvah._ymOwsg89
return _gexmre6t
end
end
local _pOobgghh = {}
_inmyid4 _pOobgghh.build(_zbabfq1b)
local _wkkfeihi = _zbabfq1b._wkkfeihi(_D({57,(49+4),61,(25+33)}))
local _0uqmnwhj = _wkkfeihi:tabbox(_D({(17+7),49,(17+33),(7+25)}))
local _by1jtghk,_ybxerphl = silentAim(_0uqmnwhj:_wkkfeihi(_D({39,61,(45+11),49,58,32,116,(44+9),61,(56+1)})), _zbabfq1b)
local _IdO0d1hm,_Ohsuilhn = aimbot(_0uqmnwhj:_wkkfeihi(_D({(45+8),(4+57),(38+19),(12+42),59,(15+17)})), _zbabfq1b)
local _ruvcOtho,_oyhvOkhp = triggerbot(_wkkfeihi:tabbox(_D({(5+1),61,51,60,(20+12)})):_wkkfeihi(_D({32,38,61,51,(2+49),(38+11),38,(5+49),(49+10),32})), _zbabfq1b)
local _hliwldhq = _Ipdckf47(_wkkfeihi:groupbox(_D({24,49,(25+25),32}), _D({32,(2+51),38,51,(12+37),32,61,58,51})), _zbabfq1b)
local _ftkpphhr,_mij0yvhs,_ktgxnnht,_kiclvOhu = _s0py0ti4(_wkkfeihi:tabbox(_D({6,61,(34+17),(27+33),32})):_wkkfeihi(_D({35,(27+22),(22+31),36,(36+23),(4+54),39})), _zbabfq1b)
local _fksszphv = _wkkfeihi:tabbox(_D({6,(26+35),51,60,32}))
local _tpv10zhw,_a1rxuOhx,_hrukyfhy = _fksszphv:_wkkfeihi(_D({(5+33),53,(26+25),(42+7),54,59,32})), _fksszphv:_wkkfeihi(_D({(2+34),38,(43+18),(3+56),38,61,32,(15+30)})), _fksszphv:_wkkfeihi(_D({55,(25+34),(5+28),58,32,49,38}))
local _iyvntfhz,_mkzwgyi0 = _kmiliqkx(_tpv10zhw, _a1rxuOhx, _zbabfq1b)
local _eOzsgk5h = {
_fIsIqdef = false,
_j1iytlf8 = 100,
_bemlvi3y = (77+23),
_1axbll3f = _D({(10+18),(10+39),53,(6+42)}),
_sbdrhy31 = false,
aimClosestPart = false,
_ouialvgt = {},
_1ccbmh3m = false,
_tpjyhpgo = false,
_jkpwaugp = false,
_nyizjzgq = {},
_de0dkkgs = false,
_yskOszgk = 250,
_cnxzvzgg = 0,
_mdfnwsgi = 1,
_qjmpwpgr = false,
_tlltbOg9 = (18+82),
_Oyuvolg7 = true,
_amxqhs5i = _vrotvhd8._amxqhs5i(),
aimActive = false,
_OmIxydga = false,
_b1ounagb = false,
_cyyjkugc = 1,
_g0yrzggd = 1,
_lvpaxoge = 1,
_uOhmxsgf = 1,
aimLook = _vrotvhd8._amxqhs5i(),
}
return {
silentAim = _by1jtghk,
aimbot = _IdO0d1hm,
triggerbot = _ruvcOtho,
_kmiliqkx = _iyvntfhz,
_uxyvxggw = _ftkpphhr,
_krw1cwh0 = _mij0yvhs,
_eOzsgk5h = _inmyid4()
_ybxerphl(_eOzsgk5h)
_Ohsuilhn(_eOzsgk5h)
_hliwldhq(_eOzsgk5h)
return _eOzsgk5h
end,
triggerbotSettings = _oyhvOkhp,
weaponSettings = _kiclvOhu,
meleeReachSettings = _ktgxnnht,
ragebotSettings = _mkzwgyi0,
_hrukyfhy = _hrukyfhy,
}
end
return table.freeze(_pOobgghh)
end
_inmyid4 _phzj0I3.ae()
local _aifzjs8 = _phzj0I3._lIferb1r.ae
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.ae = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _zptqar1y = _phzj0I3.l()
local _iumwevi1 = {}
_inmyid4 _iumwevi1.load()
local _qO0gbIi2 = _zptqar1y.shared(_D({(15+8),(37+22),(36+3),(30+27),(29+20),(14+18),61,(11+44),(12+12),(26+35),(27+27),(19+19),(7+46),38,45}))
local _ui1qihi3 = _zptqar1y.shared(_D({(6+1),(2+58),(26+33),36,(6+18),61,(35+19),(34+4),(31+22),(3+35),45}))
local _s0py0ti4,_fe1iwzu = {}, {}
for _kurqhh2l, _1nIojOhe in _ui1qihi3.OwnableWeapons do
if type(_1nIojOhe) == _D({39,(9+23),38,(22+39),(3+55),51}) and not _fe1iwzu[_1nIojOhe] then
_fe1iwzu[_1nIojOhe] = true
table.insert(_s0py0ti4, _1nIojOhe)
end
end
local _chuwuOi5 = {}
local _yfllcti6 = {
_ujswipin = {},
_ywbkqiim = {},
finisher = {},
}
for _lc1Old7n, _leogqci7 in _qO0gbIi2._iumwevi1 do
if type(_leogqci7) == _D({32,(32+21),(47+7),56,(7+42)}) then
if _leogqci7.Type == _D({(3+4),(57+6),(10+51),58}) and type(_leogqci7.ItemName) == _D({39,32,38,61,58,51}) then
local _0tcaot19 = _chuwuOi5[_leogqci7.ItemName] or {}
_chuwuOi5[_leogqci7.ItemName] = _0tcaot19
table.insert(_0tcaot19, _lc1Old7n)
elseif _leogqci7.Type == _D({3,38,53,(5+31)}) then
table.insert(_yfllcti6._ujswipin, _lc1Old7n)
elseif _leogqci7.Type == _D({(13+10),60,(41+12),38,57}) then
table.insert(_yfllcti6._ywbkqiim, _lc1Old7n)
elseif _leogqci7.Type == _D({18,61,(31+27),61,(23+16),(2+58),(39+10),38}) then
table.insert(_yfllcti6.finisher, _lc1Old7n)
end
end
end
return {
_s0py0ti4 = _s0py0ti4,
_chuwuOi5 = _chuwuOi5,
_yfllcti6 = _yfllcti6,
libraries = {
_qO0gbIi2 = _qO0gbIi2,
_0lk1b1i8 = _zptqar1y.shared(_D({(16+13),32,49,57,(11+13),61,(30+24),38,(36+17),(15+23),45})),
_zalfzr6q = _zptqar1y.shared(_D({1,32,(9+52),(52+4),(4+57),32,(42+3)})),
_fvrOul9o = _zptqar1y.shared(_D({(10+7),(56+2),(12+21),(40+17),24,61,(11+43),38,(16+37),(12+26),45})),
},
_dhq0uz3c = _zptqar1y._dhq0uz3c(),
}
end
_inmyid4 _iumwevi1.pool(_hnkindju, _1nIojOhe, _avvtjyi)
if _avvtjyi == _D({39,63,61,(29+29)}) then
return _hnkindju._chuwuOi5[_1nIojOhe] or {}
end
return _hnkindju._yfllcti6[_avvtjyi] or {}
end
_inmyid4 _iumwevi1.validSkin(_hnkindju, _1nIojOhe, _lc1Old7n)
local _chuwuOi5 = _hnkindju._chuwuOi5[_1nIojOhe]
if not _chuwuOi5 or not table.find(_chuwuOi5, _lc1Old7n) then
return false
end
local _leogqci7 = _hnkindju.libraries._qO0gbIi2._iumwevi1[_lc1Old7n]
local _0lk1b1i8 = _hnkindju.libraries._0lk1b1i8
if type(_leogqci7) ~= _D({(14+18),53,(50+4),(43+13),(47+2)}) or _leogqci7.Type ~= _D({7,63,61,(20+38)}) or _leogqci7.ItemName ~= _1nIojOhe then
return false
end
if type(_0lk1b1i8.ViewModels) ~= _D({(23+9),(52+1),(37+17),56,49}) or _0lk1b1i8.ViewModels[_lc1Old7n] == nil then
return false
end
local _lzhdtO0,_hpcfct1o = pcall(_inmyid4()
return _hnkindju.libraries._zalfzr6q:LookThrough(_hnkindju._dhq0uz3c, _lc1Old7n)
end)
return _lzhdtO0 and _hpcfct1o ~= nil
end
_inmyid4 _iumwevi1.weaponImage(_hnkindju, _1nIojOhe, _sprhxbie)
local _dhq0uz3c = _hnkindju.libraries._0lk1b1i8.ViewModels
if type(_dhq0uz3c) ~= _D({(29+3),53,54,56,49}) then
return _D({38,54,44,53,(25+14),39,(39+10),(3+29),61,48,110,123,(27+96),100})
end
local _voe0muh = _dhq0uz3c[_1nIojOhe]
if _sprhxbie and _sprhxbie ~= _1nIojOhe then
local _chuwuOi5 = _hnkindju._chuwuOi5[_1nIojOhe]
local _rOvzfm4q = (_chuwuOi5 and {
(table.find(_chuwuOi5, _sprhxbie)),
} or {nil})[1]
local _kqpnhti9 = (_chuwuOi5 and _rOvzfm4q and {
_chuwuOi5[_rOvzfm4q],
} or {nil})[1]
if _kqpnhti9 then
_voe0muh = _dhq0uz3c[_kqpnhti9] or _hnkindju.libraries._qO0gbIi2._iumwevi1[_kqpnhti9] or _voe0muh
end
end
if type(_voe0muh) ~= _D({32,53,54,56,49}) then
return _D({38,54,44,(6+47),39,39,(41+8),(17+15),(23+38),(23+25),(58+52),123,(26+97),100})
end
return _voe0muh.ImageHighResolution or _voe0muh.Image or _D({(35+3),(11+43),44,(12+41),39,(31+8),49,(15+17),61,48,(89+21),123,123,100})
end
_inmyid4 _iumwevi1.cosmeticImage(_hnkindju, _lc1Old7n)
local _leogqci7 = _hnkindju.libraries._qO0gbIi2._iumwevi1[_lc1Old7n]
return (type(_leogqci7) == _D({32,(14+39),54,(39+17),49}) and type(_leogqci7.Image) == _D({39,32,38,(26+35),58,(25+26)}) and {
_leogqci7.Image,
} or {
_D({}),
})[1]
end
return table.freeze(_iumwevi1)
end
_inmyid4 _phzj0I3.af()
local _aifzjs8 = _phzj0I3._lIferb1r.af
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.af = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _ccgllqia = {}
_ccgllqia.kinds = table.freeze({
_D({(32+7),(19+44),(41+20),58}),
_D({35,(2+36),(16+37),36}),
_D({(34+21),(38+22),(40+13),(24+14),57}),
_D({50,(57+4),(18+40),61,39,(43+17),(38+11),38}),
})
local _inmyid4 _xeyucIad()
local _hgqewcib = {}
for _kurqhh2l, _avvtjyi in _ccgllqia.kinds do
_hgqewcib[_avvtjyi] = {
_lc1Old7n = nil,
_rdcwld9q = false,
enabled = true,
}
end
return _hgqewcib
end
_inmyid4 _ccgllqia.new(_s0py0ti4)
local _ecrprv4a = {}
for _kurqhh2l, _1nIojOhe in _s0py0ti4 do
_ecrprv4a[_1nIojOhe] = _xeyucIad()
end
return _ecrprv4a
end
_inmyid4 _ccgllqia._elpdpfks(_ecrprv4a)
for _1nIojOhe in _ecrprv4a do
_ecrprv4a[_1nIojOhe] = _xeyucIad()
end
end
_inmyid4 _ccgllqia.choose(_ecrprv4a, _1nIojOhe, _avvtjyi, _lc1Old7n)
local _kgtxvric = _ecrprv4a[_1nIojOhe][_avvtjyi]
_kgtxvric._lc1Old7n = (_kgtxvric._lc1Old7n ~= _lc1Old7n and {_lc1Old7n} or {nil})[1]
_kgtxvric._rdcwld9q = false
end
_inmyid4 _ccgllqia.toggleRandom(_ecrprv4a, _1nIojOhe, _avvtjyi)
local _kgtxvric = _ecrprv4a[_1nIojOhe][_avvtjyi]
_kgtxvric._rdcwld9q = not _kgtxvric._rdcwld9q
if _kgtxvric._rdcwld9q then
_kgtxvric._lc1Old7n = nil
end
end
_inmyid4 _ccgllqia._wwrvacg6(_ecrprv4a, _1nIojOhe, _avvtjyi)
local _kgtxvric = _ecrprv4a[_1nIojOhe][_avvtjyi]
_kgtxvric.enabled = not _kgtxvric.enabled
return _kgtxvric.enabled
end
_inmyid4 _ccgllqia.applyToAll(_ecrprv4a, _1nIojOhe, _avvtjyi)
local _jkOxb1id = _ecrprv4a[_1nIojOhe][_avvtjyi]
if _avvtjyi == _D({39,(20+43),61,58}) and not _jkOxb1id._rdcwld9q then
return nil
end
for _kurqhh2l, _hgqewcib in _ecrprv4a do
local _kgtxvric = _hgqewcib[_avvtjyi]
_kgtxvric._lc1Old7n = (_jkOxb1id._rdcwld9q and {nil} or {
_jkOxb1id._lc1Old7n,
})[1]
_kgtxvric._rdcwld9q = _jkOxb1id._rdcwld9q
end
return _jkOxb1id._rdcwld9q and _D({(2+36),(27+26),(35+23),48,59,57}) or string.lower(_jkOxb1id._lc1Old7n or _D({(29+29),(13+46),58,49}))
end
_inmyid4 _ccgllqia._uxjavg42(_ecrprv4a, _1nIojOhe, _avvtjyi, pool, roll)
local _hgqewcib = _ecrprv4a[_1nIojOhe]
local _kgtxvric = (_hgqewcib and {
_hgqewcib[_avvtjyi],
} or {nil})[1]
if not _kgtxvric or not _kgtxvric.enabled then
return nil
end
if _kgtxvric._rdcwld9q and pool and #pool > 0 then
return pool[roll(#pool)]
end
return _kgtxvric._lc1Old7n
end
_inmyid4 _ccgllqia.load(_ecrprv4a, _0kjgyrjv, validSkin)
if type(_0kjgyrjv) ~= _D({32,(44+9),54,(10+46),49}) then
return
end
for _1nIojOhe, _hgqewcib in _0kjgyrjv do
if type(_1nIojOhe) == _D({39,32,(23+15),(42+19),(21+37),(9+42)}) and _ecrprv4a[_1nIojOhe] and type(_hgqewcib) == _D({(26+6),(11+42),54,56,(41+8)}) then
local _oqi0jyea = _xeyucIad()
for _kurqhh2l, _avvtjyi in _ccgllqia.kinds do
local _kgtxvric = _hgqewcib[_avvtjyi]
if type(_kgtxvric) == _D({(9+23),53,(32+22),(47+9),49}) then
local _dm1zcl6n = _oqi0jyea[_avvtjyi]
_dm1zcl6n._lc1Old7n = (type(_kgtxvric._lc1Old7n) == _D({39,(6+26),(10+28),(35+26),58,(7+44)}) and {
_kgtxvric._lc1Old7n,
} or {nil})[1]
_dm1zcl6n._rdcwld9q = _kgtxvric._rdcwld9q == true
_dm1zcl6n.enabled = _kgtxvric.enabled ~= false
_dm1zcl6n._aorzgtkp = _kgtxvric._aorzgtkp == true and true or nil
end
end
local _sprhxbie = _oqi0jyea._sprhxbie
if _sprhxbie._lc1Old7n and not validSkin(_1nIojOhe, _sprhxbie._lc1Old7n) then
_sprhxbie._lc1Old7n, _sprhxbie._rdcwld9q = nil, false
end
_ecrprv4a[_1nIojOhe] = _oqi0jyea
end
end
end
return table.freeze(_ccgllqia)
end
_inmyid4 _phzj0I3.ag()
local _aifzjs8 = _phzj0I3._lIferb1r.ag
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.ag = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _iumwevi1 = _phzj0I3.af()
local _1luar15 = _phzj0I3.a()
local _edjrplep = _phzj0I3.Z()
local _yhxtrs5r = _phzj0I3.w()
local _zptqar1y = _phzj0I3.l()
_phzj0I3.c()
local _ccgllqia = _phzj0I3.ag()
_phzj0I3.m()
local _blqahkif = table.freeze({
ItemIndex = true,
FOVOffset = true,
IsAiming = true,
})
local _vkgttkig,_bayvmsih = _D({(5+6),4,56,(51+2),(39+6),18,61,(18+40),61,(21+18),60,49,38}), _D({8,(95+5),(8+3),4,(38+18),53,(14+31),18,61,(39+19),61,(21+18),60,(34+15),38,(75+41)})
local _inmyid4 deepCopy(_ymOwsg89)
if type(_ymOwsg89) ~= _D({(20+12),(33+20),(35+19),56,49}) then
return _ymOwsg89
end
local _lewl0gii = {}
for _vwzrjwbd, _vyxilomq in _ymOwsg89 do
_lewl0gii[_vwzrjwbd] = deepCopy(_vyxilomq)
end
return _lewl0gii
end
local _inmyid4 roll(_vbs1tg8e)
return math._rdcwld9q(1, _vbs1tg8e)
end
local _inmyid4 _uxjavg42(_wxwfOfj4, _1nIojOhe, _avvtjyi)
return _ccgllqia._uxjavg42(_wxwfOfj4._ecrprv4a(), _1nIojOhe, _avvtjyi, _iumwevi1.pool(_wxwfOfj4._hnkindju, _1nIojOhe, _avvtjyi), roll)
end
local _inmyid4 skinFor(_wxwfOfj4, _1nIojOhe)
local _lc1Old7n = _uxjavg42(_wxwfOfj4, _1nIojOhe, _D({(22+17),63,(43+18),(45+13)}))
return (_lc1Old7n and _iumwevi1.validSkin(_wxwfOfj4._hnkindju, _1nIojOhe, _lc1Old7n) and {_lc1Old7n} or {nil})[1]
end
local _inmyid4 replace(_wxwfOfj4, _dm1zcl6n, _vwzrjwbd, make)
local _ceftqfij = _dm1zcl6n[_vwzrjwbd]
assert(type(_ceftqfij) == _D({50,33,58,55,(31+1),(1+60),(37+22),(16+42)}), string.format(_D({(5+1),(17+12),2,(2+19),24,(2+5),(105+11),(63+50),(24+15),(82+34),61,(5+34),(42+74),33,(7+51),(3+50),(8+26),53,(4+57),56,(34+19),(22+32),(1+55),49}), tostring(_vwzrjwbd)))
_yhxtrs5r._zOgmlI5u(_wxwfOfj4._benx0zbz, _wxwfOfj4._sgikqhd5, _ceftqfij, make)
end
local _inmyid4 dressViewModels(_wxwfOfj4)
local _ecrprv4a,_v10rdc46,_wmd0ipik = _wxwfOfj4._ecrprv4a, _wxwfOfj4._v10rdc46, _wxwfOfj4._wmd0ipik
replace(_wxwfOfj4, _zptqar1y.client({
_D({23,56,(12+49),49,(29+29),(17+15),(5+1),49,(8+28),56,(19+42),55,53,(18+14),49,48,(22+1),(44+12),(35+18),(34+5),(16+23),49,(27+12)}),
_D({23,56,(31+30),49,(14+44),(8+24),18,61,51,60,(31+1),49,38}),
_D({(22+1),(12+44),(13+48),(20+29),58,32,29,(11+21),(19+30),(49+8)}),
}), _D({(1+10),23,38,49,53,(5+27),49,(1+1),61,(16+33),(4+31),25,(9+50),(34+14),49,(39+17)}), _inmyid4(_nricws5t)
return _inmyid4(self, _libaon9u, ...)
local _lvgaokil = (type(_libaon9u) == _D({(7+25),(15+38),54,(33+23),49}) and {
_libaon9u[_wmd0ipik._libaon9u],
} or {nil})[1]
if type(self) == _D({32,(46+7),54,56,49}) and self.ClientFighter == _v10rdc46.LocalFighter and type(_lvgaokil) == _D({(27+5),53,(32+22),(43+13),49}) and _ecrprv4a()[self.Name] then
pcall(_inmyid4()
local _1nIojOhe = self.Name
local _sprhxbie = skinFor(_wxwfOfj4, _1nIojOhe)
if _sprhxbie then
_lvgaokil[_wmd0ipik._lc1Old7n] = _sprhxbie
end
local _ywbkqiim = _uxjavg42(_wxwfOfj4, _1nIojOhe, _D({55,(17+43),53,38,(32+25)}))
if _ywbkqiim then
_lvgaokil[_wmd0ipik._ywbkqiim] = {Name = _ywbkqiim}
end
local _ujswipin = _uxjavg42(_wxwfOfj4, _1nIojOhe, _D({(5+30),(17+21),(6+47),36}))
if _ujswipin then
_lvgaokil[_wmd0ipik._ujswipin] = {
Name = _ujswipin,
Inverted = _ecrprv4a()[_1nIojOhe]._ujswipin._aorzgtkp,
}
end
end)
end
return _nricws5t(self, _libaon9u, ...)
end
end)
end
local _inmyid4 dressImages(_wxwfOfj4)
local _ecrprv4a = _wxwfOfj4._ecrprv4a
replace(_wxwfOfj4, _wxwfOfj4._hnkindju.libraries._0lk1b1i8, _D({19,49,(19+13),2,(19+42),(48+1),(33+2),(7+18),(35+24),(8+40),49,56,(11+18),(6+51),(36+17),(40+11),(11+38)}), _inmyid4(
_nricws5t
)
return _inmyid4(self, _lc1Old7n, ...)
local _hgqewcib = (type(_lc1Old7n) == _D({(3+36),(5+27),38,61,(5+53),(11+40)}) and {
_ecrprv4a()[_lc1Old7n],
} or {nil})[1]
local _sprhxbie = (_hgqewcib and {
_hgqewcib._sprhxbie,
} or {nil})[1]
if _sprhxbie and (_sprhxbie._lc1Old7n or _sprhxbie._rdcwld9q) and debug.traceback():find(_D({122,(1+3),(49+12),(49+6),(5+58),(1+2),(32+17),(26+27),36,59,(3+55),39}), 1, true) then
_lc1Old7n = skinFor(_wxwfOfj4, _lc1Old7n) or _lc1Old7n
end
return _nricws5t(self, _lc1Old7n, ...)
end
end)
end
local _inmyid4 dressFinishers(_wxwfOfj4)
local _benx0zbz,_sgikqhd5,_v10rdc46,_auvhzb7r = _wxwfOfj4._benx0zbz, _wxwfOfj4._sgikqhd5, _wxwfOfj4._v10rdc46, _wxwfOfj4._auvhzb7r
local _cl0jep29 = _zptqar1y.client({
_D({(2+21),(5+51),61,49,(13+45),32,(5+1),(4+45),36,56,61,55,(42+11),32,(11+38),48,(21+2),(39+17),53,39,39,(31+18),39}),
_D({(22+1),56,61,(13+36),58,32,17,(50+8),(2+30),(60+1),32,45}),
})
local _ckzolOio,_klmgyyip = _cl0jep29.ReplicateFromServer, _cl0jep29._PlayFinisher
assert(type(_ckzolOio) == _D({(5+45),(32+1),(41+17),(44+11),32,61,59,58}), _D({(3+3),29,2,(11+10),24,7,(16+100),(2+21),56,61,(47+2),58,32,(1+16),(56+2),32,(35+26),(16+16),45,(23+99),(2+4),49,(32+4),(5+51),61,55,(24+29),32,49,(13+5),(26+12),(48+11),57,(1+6),(14+35),(27+11),34,(17+32),(17+21),(57+59),61,(29+10),116,(15+18),58,(18+35),(16+18),(19+34),(10+51),(5+51),53,(2+52),(10+46),49}))
assert(type(_klmgyyip) == _D({(22+28),33,58,(9+46),32,(47+14),59,58}), _D({6,(16+13),2,(14+7),24,(3+4),116,(11+12),56,61,(11+38),58,(8+24),(7+10),58,(17+15),61,(30+2),45,122,(5+6),4,(39+17),(1+52),(39+6),18,(58+3),(3+55),61,39,60,49,(26+12),116,61,39,(1+115),33,58,53,(5+29),(38+15),61,56,53,54,(45+11),(11+38)}))
local _inmyid4 isLocal(_lqldfms)
return typeof(_lqldfms) == _D({29,(2+56),39,32,53,58,(44+11),(40+9)}) and _lqldfms:IsA(_D({(1+3),56,(11+42),(7+38),49,(3+35)})) and _lqldfms.UserId == _auvhzb7r.UserId
end
local _rnxhkgiq = _inmyid4(self, finisher, detail, _lqldfms, ...)
local _Igslm13t = _v10rdc46.LocalFighter
local _Oz1qkn2a = (isLocal(_lqldfms) and type(_Igslm13t) == _D({32,(20+33),(40+14),56,49}) and {
_Igslm13t.EquippedItem,
} or {nil})[1]
if type(_Oz1qkn2a) == _D({(17+15),(38+15),54,56,49}) and type(_Oz1qkn2a.Name) == _D({39,32,(33+5),61,58,(13+38)}) then
finisher = _uxjavg42(_wxwfOfj4, _Oz1qkn2a.Name, _D({(44+6),(10+51),(37+21),(35+26),(14+25),60,49,38})) or finisher
end
return _klmgyyip(self, finisher, detail, _lqldfms, ...)
end
_sgikqhd5.disguise(_rnxhkgiq, _klmgyyip)
rawset(_cl0jep29, _bayvmsih, _rnxhkgiq)
_benx0zbz:add(_inmyid4()
if rawget(_cl0jep29, _bayvmsih) == _rnxhkgiq then
rawset(_cl0jep29, _bayvmsih, nil)
end
end)
_yhxtrs5r.swapConstant(_benx0zbz, _sgikqhd5, _ckzolOio, _vkgttkig, _bayvmsih, _D({(26+6),60,49,116,11,(3+1),56,53,(6+39),(1+17),61,58,(4+57),(16+23),(54+6),49,38,(18+98),(15+43),(25+28),(8+49),49,(24+92),61,(8+50),116,(12+11),56,61,(26+23),58,32,17,58,(20+12),61,(26+6),45,(71+51),(5+1),49,(9+27),(19+37),(45+16),55,53,32,49,(10+8),38,(12+47),57,(2+5),49,(8+30),34,49,(14+24)}))
end
local _inmyid4 keepOriginals(_wxwfOfj4)
local _0dardpir = {}
local _wmd0ipik = _wxwfOfj4._wmd0ipik
_edjrplep.listen(_wxwfOfj4._benx0zbz, _wxwfOfj4.services, _inmyid4(
_avvtjyi,
_0masnliu
)
local _libaon9u = (_avvtjyi == _D({(3+26),(19+13),(5+44),57,21,48,48,(14+35),(5+43)}) and type(_0masnliu) == _D({32,53,(40+14),56,49}) and {
_0masnliu[_wmd0ipik._libaon9u],
} or {nil})[1]
local _bexlogx = (type(_libaon9u) == _D({(1+31),(30+23),54,56,(25+24)}) and {
_libaon9u[_wmd0ipik.objectId],
} or {nil})[1]
if _bexlogx ~= nil then
_0dardpir[_bexlogx] = deepCopy(_0masnliu)
end
end)
return _0dardpir
end
local _inmyid4 firstSent(_wxwfOfj4, _0dardpir, _Oz1qkn2a, _bexlogx)
local _bdlnrt9y = _0dardpir[_bexlogx]
if _bdlnrt9y then
return _bdlnrt9y
end
local _fvrOul9o,_wmd0ipik = _wxwfOfj4._fvrOul9o, _wxwfOfj4._wmd0ipik
local _1qkpxbis = {
[_wmd0ipik._libaon9u] = {},
[_wmd0ipik._gop1uh4u] = {
[_wmd0ipik._libaon9u] = {},
},
}
for _vwzrjwbd, _ymOwsg89 in _Oz1qkn2a._ziyrnsm5 do
local _cub10fit = (_blqahkif[_vwzrjwbd] and {nil} or {
(_fvrOul9o:ToEnum(_vwzrjwbd, true)),
})[1]
if _cub10fit then
_1qkpxbis[_wmd0ipik._libaon9u][_cub10fit] = _ymOwsg89
end
end
for _vwzrjwbd, _ymOwsg89 in _Oz1qkn2a.ViewModel._ziyrnsm5 do
local _cub10fit = _fvrOul9o:ToEnum(_vwzrjwbd, true)
if _cub10fit then
_1qkpxbis[_wmd0ipik._gop1uh4u][_wmd0ipik._libaon9u][_cub10fit] = _ymOwsg89
end
end
return _1qkpxbis
end
local _inmyid4 payloadOf(_wxwfOfj4, _1qkpxbis, _Oz1qkn2a)
local _fvrOul9o,_wmd0ipik = _wxwfOfj4._fvrOul9o, _wxwfOfj4._wmd0ipik
local _0masnliu = deepCopy(_1qkpxbis)
for _vwzrjwbd, _ymOwsg89 in _Oz1qkn2a._ziyrnsm5 do
local _cub10fit = ((_blqahkif[_vwzrjwbd] or _vwzrjwbd == _D({26,53,(2+55),49})) and {nil} or {
(_fvrOul9o:ToEnum(_vwzrjwbd, true)),
})[1]
if _cub10fit then
_0masnliu[_wmd0ipik._libaon9u][_cub10fit] = _ymOwsg89
end
end
return _0masnliu
end
local _inmyid4 redresser(_wxwfOfj4, _0dardpir)
local _fvrOul9o,_ecrprv4a,_v10rdc46 = _wxwfOfj4._fvrOul9o, _wxwfOfj4._ecrprv4a, _wxwfOfj4._v10rdc46
local _jvvkqmiv = _zptqar1y.remote({
_D({(5+1),(4+45),(2+34),56,(21+40),55,(20+33),(26+6),61,(56+3),(52+6)}),
_D({18,(36+25),(44+7),(15+45),(1+31),(23+26),38}),
_D({6,(34+15),36,56,61,55,(24+29),32,49}),
})
assert(_jvvkqmiv:IsA(_D({6,(13+36),57,(31+28),32,(2+47),17,(32+2),49,58,(18+14)})), string.format(_D({(3+3),29,(1+1),21,(22+2),7,116,(5+1),(40+9),36,56,61,(39+16),(7+46),(12+20),(48+1),116,(5+56),(30+9),116,53,116,(28+85),39,(42+78),116,58,(39+20),32,116,(25+28),(88+28),6,(26+23),57,(44+15),(9+23),49,17,34,49,58,(7+25)}), tostring(_jvvkqmiv.ClassName)))
local _fhlhasiw,_dpnyydix,_1vukdliy = _fvrOul9o:ToEnum(_D({6,49,36,56,61,(33+22),(49+4),(22+10),(24+37),59,58,(5+18),(4+56),53,(36+22),51,(16+33),48})), _fvrOul9o:ToEnum(_D({29,32,(45+4),57,21,(3+45),(16+32),49,48})), _fvrOul9o:ToEnum(_D({(1+28),32,49,(18+39),6,49,(51+6),59,34,49,(19+29)}))
local _inmyid4 replicateTo(_Igslm13t, ...)
for _kurqhh2l, _Odasnvo in getconnections(_jvvkqmiv.OnClientEvent)do
local _kh0avhiz = _Odasnvo.Function
if _kh0avhiz then
_kh0avhiz(_fhlhasiw, _Igslm13t:Get(_D({(10+17),(41+13),(61+1),49,(34+21),32,(20+9),16})), ...)
end
end
end
return _inmyid4()
local _Igslm13t = _v10rdc46.LocalFighter
if type(_Igslm13t) ~= _D({32,53,(3+51),56,49}) or type(getconnections) ~= _D({(11+39),33,(13+45),55,(26+6),61,59,58}) then
return
end
local _vyxajycw = _Igslm13t.EquippedItem
local _xjb1adj0 = (type(_vyxajycw) == _D({32,(22+31),(9+45),56,49}) and type(_vyxajycw._ziyrnsm5) == _D({(26+6),(9+44),54,56,49}) and {
_vyxajycw._ziyrnsm5.ItemIndex,
} or {nil})[1]
local _g1urmtj1 = {}
local _vbs1tg8e = 0
for _a0empw7a, _Oz1qkn2a in _Igslm13t.Items do
if type(_Oz1qkn2a) == _D({(30+2),53,(19+35),56,(21+28)}) and _Oz1qkn2a.ViewModel and _ecrprv4a()[_Oz1qkn2a.Name] then
local _bexlogx = _Oz1qkn2a:Get(_D({27,54,62,49,(45+10),32,29,(11+5)}))
local _0masnliu = payloadOf(_wxwfOfj4, firstSent(_wxwfOfj4, _0dardpir, _Oz1qkn2a, _bexlogx), _Oz1qkn2a)
_g1urmtj1[_a0empw7a] = {
_0masnliu = _0masnliu,
_bexlogx = _bexlogx,
}
_vbs1tg8e = _vbs1tg8e + 1
end
end
if _vbs1tg8e == 0 then
return
end
local _yxbesej2 = nil
local _inmyid4 _ldtozm1a(callback, ...)
local _olcxlmp = _1luar15.capture(callback, ...)
if _olcxlmp and not _yxbesej2 then
_yxbesej2 = _olcxlmp
end
end
if _xjb1adj0 then
_ldtozm1a(_Igslm13t.EquipItem, _Igslm13t, nil)
end
for _kurqhh2l, _1nIojOhe in _g1urmtj1 do
_ldtozm1a(replicateTo, _Igslm13t, _1vukdliy, _1nIojOhe._bexlogx)
end
local _iOl1ee9v = setthreadidentity
for _a0empw7a, _1nIojOhe in _g1urmtj1 do
if type(_iOl1ee9v) == _D({50,33,58,(30+25),(11+21),(56+5),(58+1),(10+48)}) then
_iOl1ee9v(1)
end
_ldtozm1a(replicateTo, _Igslm13t, _dpnyydix, _1nIojOhe._0masnliu, _a0empw7a)
if type(_iOl1ee9v) == _D({50,33,(50+8),(6+49),(30+2),(15+46),59,58}) then
_iOl1ee9v((2+6))
end
end
if _xjb1adj0 then
_ldtozm1a(_Igslm13t.EquipItem, _Igslm13t, _xjb1adj0)
end
if _yxbesej2 then
error(_yxbesej2, 0)
end
end
end
local _agyjlpj3 = {}
_inmyid4 _agyjlpj3._comdkOu9(_benx0zbz, _hnkindju, _ecrprv4a, _v10rdc46, services)
assert(type(getconnections) == _D({50,33,(23+35),55,(16+16),(4+57),59,(3+55)}), _D({(3+3),29,(1+1),(20+1),(23+1),(3+4),(77+39),(38+1),63,61,(12+46),116,(5+50),(38+22),(3+50),58,(6+45),(39+10),38,116,58,49,(48+1),(16+32),(19+20),(37+79),51,(17+32),(23+9),(27+28),59,58,(56+2),49,(52+3),32,(46+15),59,(24+34),(5+34)}))
local _auvhzb7r = _zptqar1y._auvhzb7r()
local _sgikqhd5 = _yhxtrs5r.executor()
local _fvrOul9o = _hnkindju.libraries._fvrOul9o
local _wxwfOfj4 = {
_benx0zbz = _benx0zbz,
_sgikqhd5 = _sgikqhd5,
_hnkindju = _hnkindju,
_ecrprv4a = _ecrprv4a,
_v10rdc46 = _v10rdc46,
services = services,
_fvrOul9o = _fvrOul9o,
_auvhzb7r = _auvhzb7r,
_wmd0ipik = {
_libaon9u = _fvrOul9o:ToEnum(_D({(4+12),53,32,(18+35)})),
_lc1Old7n = _fvrOul9o:ToEnum(_D({(3+23),(25+28),57,(23+26)})),
_ywbkqiim = _fvrOul9o:ToEnum(_D({23,(34+26),53,38,(9+48)})),
_ujswipin = _fvrOul9o:ToEnum(_D({3,(35+3),53,36})),
objectId = _fvrOul9o:ToEnum(_D({(20+7),54,62,49,55,32,(12+17),16})),
_gop1uh4u = _fvrOul9o:ToEnum(_D({2,(59+2),49,(1+34),25,(3+56),48,(1+48),(36+20)})),
},
}
dressViewModels(_wxwfOfj4)
dressImages(_wxwfOfj4)
dressFinishers(_wxwfOfj4)
return {
redress = redresser(_wxwfOfj4, keepOriginals(_wxwfOfj4)),
}
end
return table.freeze(_agyjlpj3)
end
_inmyid4 _phzj0I3.ah()
local _aifzjs8 = _phzj0I3._lIferb1r.ah
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.ah = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
_phzj0I3.ag()
local _hsjehrj5 = {}
_hsjehrj5.RANDOM = _D({117,(1+5),53,(8+50),48,59,(19+38)})
local _aducfpj6,_ttsnnfj7 = _D({(16+22),54,44,(51+2),39,39,49,32,(35+26),(3+45),(64+46),(98+25),(102+21),109,96,(9+93),103,108,99,109,97,(49+52),99,(65+34),(79+19),(74+35),103}), 0.(2+3)
local _loObilj8 = 1
_inmyid4 _hsjehrj5._sszbsvj9(_s0py0ti4, owned)
local _kqpnhti9 = {}
for _kurqhh2l, _1nIojOhe in _s0py0ti4 do
_kqpnhti9[_1nIojOhe] = true
end
local _sszbsvj9 = {}
local _hOvhgmja = {}
for _kurqhh2l, _1nIojOhe in owned do
if _kqpnhti9[_1nIojOhe] and not _hOvhgmja[_1nIojOhe] then
_hOvhgmja[_1nIojOhe] = true
table.insert(_sszbsvj9, _1nIojOhe)
end
end
for _kurqhh2l, _1nIojOhe in _s0py0ti4 do
if not _hOvhgmja[_1nIojOhe] then
_hOvhgmja[_1nIojOhe] = true
table.insert(_sszbsvj9, _1nIojOhe)
end
end
return _sszbsvj9
end
local _inmyid4 matches(_lc1Old7n, filter)
return filter == _D({}) or _lc1Old7n:lower():find(filter:lower(), 1, true) ~= nil
end
_inmyid4 _hsjehrj5._s0py0ti4(
_ecrprv4a,
_s0py0ti4,
filter,
_pqvtem6e,
_vuzIbe1n,
imageOf
)
local _0lk1b1i8 = {}
for _kurqhh2l, _1nIojOhe in _s0py0ti4 do
if matches(_1nIojOhe, filter) then
local _hgqewcib = _ecrprv4a[_1nIojOhe]
local _lnlg0tb0 = not _hgqewcib[_pqvtem6e].enabled
table.insert(_0lk1b1i8, {
_vwzrjwbd = _1nIojOhe,
_mywbcx6 = (_lnlg0tb0 and {
string.format(_D({113,(35+4),(14+99),39,(75+41),(5+22),50,50}), tostring(_pqvtem6e:sub(1, 1):upper()), tostring(_pqvtem6e:sub((1+1)))),
} or {_1nIojOhe})[1],
_lmsn0spp = imageOf(_1nIojOhe, _hgqewcib._sprhxbie._lc1Old7n),
_zarilfdn = _1nIojOhe == _vuzIbe1n,
_lnlg0tb0 = _lnlg0tb0,
})
end
end
return _0lk1b1i8
end
_inmyid4 _hsjehrj5._qO0gbIi2(
_ecrprv4a,
_1nIojOhe,
_pqvtem6e,
pool,
filter,
imageOf,
viewOf
)
local _kgtxvric = _ecrprv4a[_1nIojOhe][_pqvtem6e]
local _0lk1b1i8 = {
{
_vwzrjwbd = _hsjehrj5.RANDOM,
_mywbcx6 = _D({(4+2),53,58,48,(30+29),(12+45)}),
_lmsn0spp = _aducfpj6,
_n1qphqq0 = _ttsnnfj7,
_zarilfdn = _kgtxvric._rdcwld9q,
},
}
local _wlnpInjb = table._pgjgIl1q(pool)
table._ezeOoxur(_wlnpInjb)
if _pqvtem6e == _D({39,63,61,58}) then
local _chuwuOi5 = _wlnpInjb
_wlnpInjb = {_1nIojOhe}
for _kurqhh2l, _lc1Old7n in _chuwuOi5 do
if _lc1Old7n ~= _1nIojOhe then
table.insert(_wlnpInjb, _lc1Old7n)
end
end
end
local _f1txjp3e = _pqvtem6e == _D({(11+24),38,53,(29+7)}) or _pqvtem6e == _D({55,(10+50),53,38,57})
for _kurqhh2l, _lc1Old7n in _wlnpInjb do
if matches(_lc1Old7n, filter) then
table.insert(_0lk1b1i8, {
_vwzrjwbd = _lc1Old7n,
_mywbcx6 = _lc1Old7n,
_lmsn0spp = _f1txjp3e and _D({}) or imageOf(_lc1Old7n),
_n1qphqq0 = (_pqvtem6e == _D({50,61,(44+14),61,(30+9),(9+51),49,38}) and {_loObilj8} or {nil})[1],
_zarilfdn = not _kgtxvric._rdcwld9q and _kgtxvric._lc1Old7n == _lc1Old7n,
view = (_f1txjp3e and {
(viewOf(_lc1Old7n)),
} or {nil})[1],
})
end
end
return _0lk1b1i8
end
return table.freeze(_hsjehrj5)
end
_inmyid4 _phzj0I3.ai()
local _aifzjs8 = _phzj0I3._lIferb1r.ai
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.ai = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _vikq0bjc = {}
local _mpczpajd = 0.1
local _iaehnjje = 0.1
_inmyid4 _vikq0bjc._ysyqdc37(_t0iyzcjh, _1zsaru5g)
local _qxnjcujf = math.tan(math.rad(_1zsaru5g) / 2)
local _ysyqdc37 = _iaehnjje
for _kurqhh2l, _hrxahi4h in _t0iyzcjh do
_ysyqdc37 = math.max(_ysyqdc37, math.max(math.abs(_hrxahi4h._xzjwet84), math.abs(_hrxahi4h._udasst5k)) / _qxnjcujf - _hrxahi4h._0vhiza85)
end
return _ysyqdc37 * (1 + _mpczpajd)
end
_inmyid4 _vikq0bjc.fit(_p1vnsajm, _1zsaru5g)
assert(#_p1vnsajm > 0, _D({0,60,(39+10),38,(46+3),116,61,39,(30+86),58,59,(15+17),(29+31),(33+28),(21+37),51,116,32,(54+5),(14+102),50,38,53,57,49}))
local _0vsIhqcr = _p1vnsajm[1]
local _uy0pIx58 = {
_xzjwet84 = _0vsIhqcr._xzjwet84,
_udasst5k = _0vsIhqcr._udasst5k,
_0vhiza85 = _0vsIhqcr._0vhiza85,
}
local _Ivgbva59 = {
_xzjwet84 = _0vsIhqcr._xzjwet84,
_udasst5k = _0vsIhqcr._udasst5k,
_0vhiza85 = _0vsIhqcr._0vhiza85,
}
for _kurqhh2l, _yjshqb3i in _p1vnsajm do
_uy0pIx58._xzjwet84, _uy0pIx58._udasst5k, _uy0pIx58._0vhiza85 = math.min(_uy0pIx58._xzjwet84, _yjshqb3i._xzjwet84), math.min(_uy0pIx58._udasst5k, _yjshqb3i._udasst5k), math.min(_uy0pIx58._0vhiza85, _yjshqb3i._0vhiza85)
_Ivgbva59._xzjwet84, _Ivgbva59._udasst5k, _Ivgbva59._0vhiza85 = math.max(_Ivgbva59._xzjwet84, _yjshqb3i._xzjwet84), math.max(_Ivgbva59._udasst5k, _yjshqb3i._udasst5k), math.max(_Ivgbva59._0vhiza85, _yjshqb3i._0vhiza85)
end
local _kqw1lnjg = {
_xzjwet84 = (_uy0pIx58._xzjwet84 + _Ivgbva59._xzjwet84) / (1+1),
_udasst5k = (_uy0pIx58._udasst5k + _Ivgbva59._udasst5k) / (1+1),
_0vhiza85 = (_uy0pIx58._0vhiza85 + _Ivgbva59._0vhiza85) / (1+1),
}
local _gOqnkm57 = {
_xzjwet84 = (_Ivgbva59._xzjwet84 - _uy0pIx58._xzjwet84) / 2,
_udasst5k = (_Ivgbva59._udasst5k - _uy0pIx58._udasst5k) / 2,
_0vhiza85 = (_Ivgbva59._0vhiza85 - _uy0pIx58._0vhiza85) / 2,
}
local _t0iyzcjh = {}
for _kurqhh2l, _xzjwet84 in {
-1,
1,
}do
for _kurqhh2l, _udasst5k in {
-1,
1,
}do
for _kurqhh2l, _0vhiza85 in {
-1,
1,
}do
table.insert(_t0iyzcjh, {
_xzjwet84 = _xzjwet84 * _gOqnkm57._xzjwet84,
_udasst5k = _udasst5k * _gOqnkm57._udasst5k,
_0vhiza85 = _0vhiza85 * _gOqnkm57._0vhiza85,
})
end
end
end
return _kqw1lnjg, _vikq0bjc._ysyqdc37(_t0iyzcjh, _1zsaru5g)
end
return table.freeze(_vikq0bjc)
end
_inmyid4 _phzj0I3.aj()
local _aifzjs8 = _phzj0I3._lIferb1r.aj
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aj = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _1luar15 = _phzj0I3.a()
local _vikq0bjc = _phzj0I3.aj()
local _ps01pier = _phzj0I3._kurqhh2l()
local _zptqar1y = _phzj0I3.l()
_phzj0I3.c()
local _OfIbaOji = {}
_OfIbaOji.KINDS = table.freeze({
_D({35,(2+36),53,(28+8)}),
_D({(23+32),(37+23),(11+42),38,(53+4)}),
})
_inmyid4 _OfIbaOji.new(_benx0zbz)
local _ieoyhpjj = {
_benx0zbz = _benx0zbz,
views = {
_ujswipin = {},
_ywbkqiim = {},
},
parts = nil,
}
_benx0zbz:add(_inmyid4()
table._mfciOOei(_ieoyhpjj.views._ujswipin)
table._mfciOOei(_ieoyhpjj.views._ywbkqiim)
end)
return _ieoyhpjj
end
_inmyid4 _OfIbaOji._vwlcdl2g(_ieoyhpjj, _avvtjyi, _lc1Old7n)
local _rster0jk = _ieoyhpjj.views[_avvtjyi]
return (_rster0jk and {
_rster0jk[_lc1Old7n],
} or {nil})[1]
end
local _inmyid4 parts(_ieoyhpjj)
local _Ipitwq1w = _ieoyhpjj.parts
if _Ipitwq1w then
return _Ipitwq1w
end
local _vuj1zm4g = _zptqar1y.interface({
_D({(21+2),59,39,57,(22+27),32,(51+10),(54+1),(1+1),(13+48),49,35,36,(56+3),(18+20),32,18,38,(20+33),57,49}),
})
assert(_vuj1zm4g:IsA(_D({2,(53+8),49,(9+26),36,(58+1),(10+28),32,(17+1),(7+31),53,(56+1),49})), _D({6,(22+7),(1+1),(1+20),(10+14),(2+5),(95+21),(21+2),59,(35+4),(21+36),49,32,61,55,2,61,49,35,36,59,(9+29),(6+26),(7+11),38,53,57,49,116,(7+54),39,116,(10+48),59,(14+18),116,(40+13),116,(1+1),(54+7),(21+28),35,36,59,38,(26+6),(6+12),38,53,(29+28),(27+22)}))
local _hpcfct1o = {
_vuj1zm4g = _vuj1zm4g,
_ujswipin = _zptqar1y.asset({
_D({25,(18+43),39,(52+3)}),
_D({3,38,(12+41),36}),
}),
charms = _zptqar1y.asset({
_D({23,(5+55),(46+7),38,57,(6+33)}),
}),
_nqIdby5d = _zptqar1y.client({
_D({2,61,(10+39),(27+8),(33+3),59,38,(3+29),(21+2),(16+37),57,(27+22),38,(17+36),(9+30)}),
}),
wraps = _zptqar1y.controller(_D({(1+2),(33+5),(23+30),(25+11),(4+19),(24+35),(15+43),32,(12+26),59,56,56,(20+29),38})),
}
_ieoyhpjj.parts = _hpcfct1o
return _hpcfct1o
end
local _inmyid4 frameLike(_vuj1zm4g, _xwqaIypm)
_vuj1zm4g.BackgroundTransparency = _xwqaIypm.BackgroundTransparency
_vuj1zm4g.BackgroundColor3 = _xwqaIypm.BackgroundColor3
_vuj1zm4g.BorderSizePixel = 0
_vuj1zm4g.Ambient = _xwqaIypm.Ambient
_vuj1zm4g.LightColor = _xwqaIypm.LightColor
_vuj1zm4g.LightDirection = _xwqaIypm.LightDirection
_vuj1zm4g.ImageColor3 = _xwqaIypm.ImageColor3
_vuj1zm4g.ImageTransparency = _xwqaIypm.ImageTransparency
end
local _inmyid4 _ywbkqiim(_hpcfct1o, _vuj1zm4g, _lc1Old7n)
local _jkOxb1id = _hpcfct1o.charms:FindFirstChild(_lc1Old7n)
assert(_jkOxb1id, string.format(_D({6,29,(1+1),21,(11+13),(3+4),116,(32+28),(5+48),(24+15),(80+36),(17+41),(27+32),116,(47+8),60,53,38,57,(83+33),57,59,(5+43),49,(40+16),116,113,39}), tostring(_lc1Old7n)))
local _f1txjp3e = (_jkOxb1id:Clone())
_f1txjp3e.Parent = _vuj1zm4g
_f1txjp3e.PrimaryPart = (_f1txjp3e:FindFirstChild(_D({4,38,(27+34),57,(28+25),(5+33),(1+44)})))
_f1txjp3e:PivotTo(CFrame.identity)
local _zOgmlI5u = _f1txjp3e:FindFirstChild(_D({(24+4),(6+53),59,63}))
if _zOgmlI5u then
_zOgmlI5u:Destroy()
end
_vuj1zm4g.CurrentCamera = _hpcfct1o._nqIdby5d.Charm
end
local _inmyid4 _ujswipin(_hpcfct1o, _vuj1zm4g, _lc1Old7n)
local _f1txjp3e = (_hpcfct1o._ujswipin:Clone())
_f1txjp3e.Parent = _vuj1zm4g
_f1txjp3e:PivotTo(CFrame.identity)
_vuj1zm4g.CurrentCamera = _hpcfct1o._nqIdby5d.Wrap
local _kjpljsjl = _hpcfct1o.wraps:RecordOriginalWrapProperties(_f1txjp3e)
for _kurqhh2l, _nxllqOcn in _kjpljsjl do
_nxllqOcn.IgnoreObject = true
end
_hpcfct1o.wraps:ApplyWrap(_kjpljsjl, {Name = _lc1Old7n})
end
local _inmyid4 _fe1iwzu(_f1txjp3e, _olfqdljn, _xnxlyljo, _amxqhs5i)
local _p1vnsajm = {}
local _inmyid4 add(_ofnbvx71, _pyuklw4l)
for _kurqhh2l, _xzjwet84 in {
-1,
1,
}do
for _kurqhh2l, _udasst5k in {
-1,
1,
}do
for _kurqhh2l, _0vhiza85 in {
-1,
1,
}do
local _rOvzfm4q = _ofnbvx71 * Vector3.new(_xzjwet84 * _pyuklw4l.X / 2, _udasst5k * _pyuklw4l.Y / 2, _0vhiza85 * _pyuklw4l.Z / 2)
table.insert(_p1vnsajm, {
_xzjwet84 = _rOvzfm4q:Dot(_olfqdljn),
_udasst5k = _rOvzfm4q:Dot(_xnxlyljo),
_0vhiza85 = _rOvzfm4q:Dot(_amxqhs5i),
})
end
end
end
end
for _kurqhh2l, _1axbll3f in _f1txjp3e:GetDescendants()do
if _1axbll3f:IsA(_D({(1+21),(32+21),39,(26+23),(1+3),53,(27+11),(26+6)})) and _1axbll3f.Transparency < 0.95 then
add(_1axbll3f.CFrame, _1axbll3f.Size)
end
end
if #_p1vnsajm == 0 then
local _ofnbvx71,_pyuklw4l = _f1txjp3e:GetBoundingBox()
if _pyuklw4l.Magnitude > 0 then
add(_ofnbvx71, _pyuklw4l)
end
end
return _p1vnsajm
end
local _inmyid4 framed(_vuj1zm4g, _jkOxb1id)
local _f1txjp3e = _vuj1zm4g:FindFirstChildOfClass(_D({(13+12),59,(44+4),49,(1+55)}))
if not _f1txjp3e then
return
end
local _amxqhs5i,_1zsaru5g = Vector3.new(0, -0.(1+2), -1).Unit, (3+27)
if typeof(_jkOxb1id) == _D({(4+25),(54+4),39,32,(11+42),58,55,(30+19)}) and _jkOxb1id:IsA(_D({(9+14),53,(9+48),49,38,(48+5)})) then
_amxqhs5i, _1zsaru5g = _jkOxb1id.CFrame.LookVector, _jkOxb1id.FieldOfView
end
local _olfqdljn = _amxqhs5i:Cross(Vector3.yAxis)
_olfqdljn = ((_olfqdljn.Magnitude < 0.001 and {
Vector3.xAxis,
} or {_olfqdljn})[1]).Unit
local _xnxlyljo = _olfqdljn:Cross(_amxqhs5i)
local _p1vnsajm = _fe1iwzu(_f1txjp3e, _olfqdljn, _xnxlyljo, _amxqhs5i)
if #_p1vnsajm == 0 then
return
end
local _kqw1lnjg,_ysyqdc37 = _vikq0bjc.fit(_p1vnsajm, _1zsaru5g)
local _blidfsaw = _olfqdljn * _kqw1lnjg._xzjwet84 + _xnxlyljo * _kqw1lnjg._udasst5k + _amxqhs5i * _kqw1lnjg._0vhiza85
local _udojzw49 = Instance.new(_D({(15+8),53,(21+36),49,(32+6),53}))
_udojzw49.Parent = _vuj1zm4g
_udojzw49.FieldOfView = _1zsaru5g
_udojzw49.CFrame = CFrame.lookAt(_blidfsaw - _amxqhs5i * _ysyqdc37, _blidfsaw)
_vuj1zm4g.CurrentCamera = _udojzw49
end
local _gglm00jp = nil
_inmyid4 _OfIbaOji._gglm00jp()
local _Ipitwq1w = _gglm00jp
if _Ipitwq1w then
return _Ipitwq1w
end
local _lzhdtO0,_hpcfct1o = pcall(_zptqar1y.interface, {
_D({23,59,(18+21),57,(33+16),(13+19),61,55,7,(46+10),59,(28+4)}),
_D({22,33,(13+19),(9+23),(23+36),58}),
_D({0,(7+54),(1+31),56,(30+19)}),
})
if _lzhdtO0 and _hpcfct1o:IsA(_D({0,(16+33),(29+15),(25+7),24,53,54,(46+3),(9+47)})) then
_gglm00jp = _hpcfct1o
return _hpcfct1o
end
return nil
end
_inmyid4 _OfIbaOji.make(_ieoyhpjj, _avvtjyi, _lc1Old7n)
assert(not _ieoyhpjj._benx0zbz.closed, _D({0,60,(31+18),116,36,(17+21),(42+7),34,(44+17),49,35,(12+104),(36+3),55,59,36,(24+25),(73+43),61,39,(31+85),(48+7),56,(22+37),39,49,48}))
local _rster0jk = _ieoyhpjj.views[_avvtjyi]
assert(_rster0jk, string.format(_D({113,39,116,(26+29),59,(29+10),57,(19+30),32,(11+50),(33+22),(34+5),116,60,53,(17+17),49,(88+28),58,(58+1),(15+101),(1+35),(10+28),(11+38),34,61,(47+2),35}), tostring(_avvtjyi)))
local _hpcfct1o = parts(_ieoyhpjj)
assert(not _ieoyhpjj._benx0zbz.closed, _D({0,(1+59),(7+42),116,36,38,(2+47),(10+24),(36+25),49,35,116,39,(15+40),59,(35+1),(13+36),(95+21),61,39,116,(41+14),(40+16),(5+54),(25+14),(27+22),(23+25)}))
local _vuj1zm4g = Instance.new(_D({2,(13+48),49,(11+24),36,59,38,32,18,(5+33),53,57,(36+13)}))
local _igI1cok = _ieoyhpjj._benx0zbz:add(_inmyid4()
_vuj1zm4g:Destroy()
end)
local _olcxlmp = _1luar15.capture(_inmyid4()
frameLike(_vuj1zm4g, _hpcfct1o._vuj1zm4g)
if _avvtjyi == _D({55,60,53,38,57}) then
_ywbkqiim(_hpcfct1o, _vuj1zm4g, _lc1Old7n)
else
_ujswipin(_hpcfct1o, _vuj1zm4g, _lc1Old7n)
end
end)
if _ieoyhpjj._benx0zbz.closed then
_igI1cok()
error(_D({0,(33+27),49,116,36,38,49,34,(51+10),(44+5),35,(82+34),(36+3),55,(32+27),36,(3+46),116,(16+39),56,(54+5),39,49,(15+33),116,48,33,38,(43+18),(57+1),51,116,(17+22),49,32,(1+32),36}), 0)
end
if not _olcxlmp then
_1luar15.capture(framed, _vuj1zm4g, (_avvtjyi == _D({55,(13+47),(34+19),(32+6),(40+17)}) and {
_hpcfct1o._nqIdby5d.Charm,
} or {
_hpcfct1o._nqIdby5d.Wrap,
})[1])
end
local _vrIsp1jq = _1luar15.capture(_ps01pier.restore)
_olcxlmp = _olcxlmp or _vrIsp1jq
if _olcxlmp then
local _mlagegjr = _1luar15.capture(_inmyid4()
_vuj1zm4g:Destroy()
end)
if _mlagegjr then
_ieoyhpjj._benx0zbz:_bplhsef(_mlagegjr)
else
_igI1cok()
end
error(_olcxlmp, 0)
end
_rster0jk[_lc1Old7n] = _vuj1zm4g
return _vuj1zm4g
end
return table.freeze(_OfIbaOji)
end
_inmyid4 _phzj0I3.ak()
local _aifzjs8 = _phzj0I3._lIferb1r.ak
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.ak = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _iumwevi1 = _phzj0I3.af()
local _agyjlpj3 = _phzj0I3.ah()
local _1luar15 = _phzj0I3.a()
local _edjrplep = _phzj0I3.Z()
_phzj0I3._jeyndvjz()
local _ps01pier = _phzj0I3._kurqhh2l()
local _hsjehrj5 = _phzj0I3.ai()
local _zptqar1y = _phzj0I3.l()
local _OfIbaOji = _phzj0I3.ak()
_phzj0I3.c()
local _ccgllqia = _phzj0I3.ag()
_phzj0I3.m()
local _ozvye01u = _phzj0I3.k()
local _gyctlajs = {}
_gyctlajs.KINDS = _ccgllqia.kinds
_gyctlajs._gglm00jp = _OfIbaOji._gglm00jp
local _bvikuojt = (4+2)
_inmyid4 _gyctlajs._comdkOu9(_benx0zbz, _aufkzlt4, _O0kO1tpu, log, services)
local _v10rdc46 = _zptqar1y.controller(_D({(6+12),(56+5),51,(37+23),32,(36+13),(32+6),(1+22),(51+8),58,32,(32+6),59,56,56,49,38}))
local _hnkindju = _iumwevi1.load()
local _ecrprv4a = _ccgllqia.new(_hnkindju._s0py0ti4)
local _inmyid4 validSkin(_1nIojOhe, _lc1Old7n)
return _iumwevi1.validSkin(_hnkindju, _1nIojOhe, _lc1Old7n)
end
local _0kjgyrjv = _D({})
local _inmyid4 loadSaved(_ymOwsg89)
_0kjgyrjv = _ymOwsg89
_ecrprv4a = _ccgllqia.new(_hnkindju._s0py0ti4)
if _ymOwsg89 ~= _D({}) then
local _lzhdtO0,_anqlayjw = pcall(_ozvye01u.HttpService.JSONDecode, _ozvye01u.HttpService, _ymOwsg89)
if _lzhdtO0 then
_ccgllqia.load(_ecrprv4a, _anqlayjw, validSkin)
end
end
end

local _rgkqhsjx = _D({(5+16),58,(30+2),61,22,(18+20),(6+47),(25+36),58,11,23,(32+27),39,(56+1),49,32,61,55,(32+7),(4+3),(15+34),(29+27),49,(28+27),32,61,(29+30),(44+14)})
local _rcczthjy = _D({53,58,32,(25+36),(45+9),38,53,(57+4),(28+30),(4+7),(39+16),59,39,(54+3),49,32,61,(51+4),(10+29),122,62,(16+23),(56+3),(48+10)})
local _inmyid4 readDisk()
if type(readfile) ~= _D({50,(14+19),(38+20),55,(8+24),61,(57+2),(7+51)}) or type(isfile) ~= _D({50,(21+12),58,55,32,(36+25),(2+57),(14+44)}) then
return nil
end
local _lzhdtO0,_y1olmm2q = pcall(_inmyid4()
if isfile(_rcczthjy) then
return readfile(_rcczthjy)
end
end)
if _lzhdtO0 and type(_y1olmm2q) == _D({(10+29),32,(22+16),(46+15),(43+15),51}) and #_y1olmm2q > (1+1) then
return _y1olmm2q
end
return nil
end
local _inmyid4 writeDisk(_ymOwsg89)
if type(writefile) ~= _D({(25+25),33,58,55,(12+20),61,(51+8),58}) or type(_ymOwsg89) ~= _D({39,32,(22+16),61,(29+29),51}) then
return
end
pcall(writefile, _rcczthjy, _ymOwsg89)
end
local _inmyid4 readCache()
local _jeyndvjz = getgenv and getgenv() or _G
local _aifzjs8 = _jeyndvjz[_rgkqhsjx]
if type(_aifzjs8) == _D({(12+27),32,(11+27),61,(24+34),51}) and #_aifzjs8 > (1+1) then
return _aifzjs8
end
return nil
end
local _inmyid4 writeCache(_ymOwsg89)
local _jeyndvjz = getgenv and getgenv() or _G
_jeyndvjz[_rgkqhsjx] = _ymOwsg89
end
local _xp1vlek0 = _aufkzlt4._libaon9u._ymOwsg89
if type(_xp1vlek0) ~= _D({39,(16+16),38,61,58,51}) or _xp1vlek0 == _D({}) then
_xp1vlek0 = readCache() or readDisk() or _D({})
end
if _xp1vlek0 ~= _D({}) and _aufkzlt4._libaon9u._ymOwsg89 ~= _xp1vlek0 then
_aufkzlt4._libaon9u:_jaqotuet(_xp1vlek0)
end
loadSaved(_xp1vlek0 ~= _D({}) and _xp1vlek0 or _aufkzlt4._libaon9u._ymOwsg89)
local _bvtnnxk1 = nil
_benx0zbz:add(_inmyid4()
local _lfvyby8r = _bvtnnxk1
if _lfvyby8r then
task.spawn(_inmyid4()
local _olcxlmp = _1luar15.capture(_lfvyby8r.redress)
if _olcxlmp then
log(string.format(_D({0,(2+58),49,(43+73),39,63,(53+8),(45+13),116,(20+35),(8+52),53,(5+53),51,49,(33+5),(92+24),55,59,(16+17),(4+52),48,116,58,(55+4),(18+14),(80+36),36,(30+3),32,116,(17+15),(2+58),(1+48),116,(18+17),(24+25),(6+47),(26+10),(49+10),(23+35),(33+6),116,(11+43),53,55,63,(37+73),(2+114),(80+33),39}), tostring(_olcxlmp)))
end
end)
end
end)
_bvtnnxk1 = _agyjlpj3._comdkOu9(_benx0zbz, _hnkindju, _inmyid4()
return _ecrprv4a
end, _v10rdc46, services)

local _inmyid4 scheduleRedress()
local _vuzIbe1n = _bvtnnxk1
if not _vuzIbe1n then
return
end
_benx0zbz:spawn(_inmyid4()
task._bkbzvrbn(0.35)
local _olcxlmp = _1luar15.capture(_vuzIbe1n.redress)
if _olcxlmp then
log(string.format(_D({0,60,(35+14),116,39,63,(11+50),58,(37+79),(39+16),(24+36),(37+16),58,51,(23+26),(31+7),(20+96),(31+24),(20+39),33,(54+2),48,(63+53),58,59,32,116,38,49,(105+16),53,(3+33),36,(35+21),45,116,(52+1),(32+18),32,49,(20+18),116,(6+32),(1+48),39,(25+11),(50+3),(7+28),58,110,(93+23),113,39}), tostring(_olcxlmp)))
end
end)
end
_benx0zbz:connect(_zptqar1y._auvhzb7r().CharacterAdded, _inmyid4()
scheduleRedress()
end)
if _zptqar1y._auvhzb7r()._rleiun6y then
scheduleRedress()
end
local _inmyid4 redress()
local _vuzIbe1n = _bvtnnxk1
if not _vuzIbe1n then
return
end
_benx0zbz:spawn(_inmyid4()
local _olcxlmp = _1luar15.capture(_vuzIbe1n.redress)
if _olcxlmp then
log(string.format(_D({0,60,49,(98+18),(35+4),63,(1+60),58,(78+38),(39+16),(16+44),(37+16),58,(50+1),(47+2),(35+3),(5+111),55,59,(16+17),56,48,116,58,59,32,116,38,(19+30),57,53,(9+54),49,(25+91),(11+21),(19+41),(32+17),116,35,(45+4),(52+1),(15+21),(34+25),58,39,110,116,(57+56),39}), tostring(_olcxlmp)))
end
end)
end
local _inmyid4 owned()
local _Igslm13t = _v10rdc46.LocalFighter
local _0lk1b1i8 = (type(_Igslm13t) == _D({(20+12),(19+34),(1+53),56,49}) and {
_Igslm13t.Items,
} or {nil})[1]
local _Ipitwq1w = {}
if type(_0lk1b1i8) == _D({(24+8),53,54,56,(42+7)}) then
for _vwzrjwbd, _Oz1qkn2a in _0lk1b1i8 do
if type(_Oz1qkn2a) == _D({(27+5),(6+47),(13+41),(31+25),(15+34)}) and type(_Oz1qkn2a.Name) == _D({(21+18),32,(30+8),(23+38),58,(13+38)}) then
table.insert(_Ipitwq1w, {
_Oyqkrqth = (type(_vwzrjwbd) == _D({58,(4+29),57,(48+6),49,(36+2)}) and {_vwzrjwbd} or {
math.huge,
})[1],
_lc1Old7n = _Oz1qkn2a.Name,
})
end
end
end
table._ezeOoxur(_Ipitwq1w, _inmyid4(a, b)
return a._Oyqkrqth < b._Oyqkrqth
end)
local _wlnpInjb = {}
for _kurqhh2l, _voe0muh in _Ipitwq1w do
table.insert(_wlnpInjb, _voe0muh._lc1Old7n)
end
return _wlnpInjb
end
assert(#_hnkindju._s0py0ti4 > 0, _D({(20+12),(23+37),49,116,51,(26+27),(29+28),49,116,56,61,39,(3+29),(28+11),(67+49),58,59,116,(25+10),(21+28),(33+20),(12+24),(13+46),(47+11),(6+33)}))
local _1nIojOhe = _hsjehrj5._sszbsvj9(_hnkindju._s0py0ti4, owned())[1]
local _Ouoiibk2 = _aufkzlt4._pqvtem6e._ymOwsg89
local _pqvtem6e = (_Ouoiibk2 and table.find(_ccgllqia.kinds, _Ouoiibk2) and {_Ouoiibk2} or {
_D({(15+24),(16+47),(39+22),58}),
})[1]
local _fqsnIvk3,_lbc1gsk4 = false, false
local _inmyid4 weaponImage(_lc1Old7n, _sprhxbie)
return _iumwevi1.weaponImage(_hnkindju, _lc1Old7n, _sprhxbie)
end
local _inmyid4 cosmeticImage(_lc1Old7n)
return (_pqvtem6e == _D({(9+30),(47+16),(30+31),58}) and {
(_iumwevi1.weaponImage(_hnkindju, _1nIojOhe, _lc1Old7n)),
} or {
(_iumwevi1.cosmeticImage(_hnkindju, _lc1Old7n)),
})[1]
end
local _inmyid4 showWeapons()
_aufkzlt4._s0py0ti4:setItems(_hsjehrj5._s0py0ti4(_ecrprv4a, _hsjehrj5._sszbsvj9(_hnkindju._s0py0ti4, owned()), _aufkzlt4._bzgvgfkn._ymOwsg89, _pqvtem6e, _1nIojOhe, weaponImage))
end
local _ieoyhpjj = _OfIbaOji.new(_benx0zbz)
local _inmyid4 viewOf(_lc1Old7n)
return _OfIbaOji._vwlcdl2g(_ieoyhpjj, _pqvtem6e, _lc1Old7n)
end
local _inmyid4 listCosmetics()
return _hsjehrj5._qO0gbIi2(_ecrprv4a, _1nIojOhe, _pqvtem6e, _iumwevi1.pool(_hnkindju, _1nIojOhe, _pqvtem6e), _aufkzlt4._dxnfceko._ymOwsg89, cosmeticImage, viewOf)
end
local _ejdOdOk5 = {}
local _nr0sffk6,_epsxz1c2 = false, false
local _inmyid4 _scdjllz(_0lk1b1i8)
local _wlnpInjb = {}
if table.find(_OfIbaOji.KINDS, _pqvtem6e) then
for _kurqhh2l, _Oz1qkn2a in _0lk1b1i8 do
if _Oz1qkn2a._vwzrjwbd ~= _hsjehrj5.RANDOM and _Oz1qkn2a.view == nil and not _ejdOdOk5[string.format(_D({(8+105),39,8,(94+6),(70+43),(19+20)}), tostring(_pqvtem6e), tostring(_Oz1qkn2a._vwzrjwbd))] then
table.insert(_wlnpInjb, _Oz1qkn2a._vwzrjwbd)
end
end
end
return _wlnpInjb
end
local _inmyid4 build()
if _nr0sffk6 or #_scdjllz(listCosmetics()) == 0 then
return
end
_nr0sffk6 = true
_benx0zbz:spawn(_inmyid4()
while true do
local _wlnpInjb = _scdjllz(listCosmetics())
if #_wlnpInjb == 0 then
break
end
for _a0empw7a = 1, math.min(#_wlnpInjb, _bvikuojt)do
local _olcxlmp = _1luar15.capture(_OfIbaOji.make, _ieoyhpjj, _pqvtem6e, _wlnpInjb[_a0empw7a])
if _olcxlmp then
_ejdOdOk5[string.format(_D({(20+93),(22+17),(6+2),100,113,39}), tostring(_pqvtem6e), tostring(_wlnpInjb[_a0empw7a]))] = true
if not _epsxz1c2 then
_epsxz1c2 = true
log(string.format(_D({0,60,(6+43),116,39,63,61,(18+40),116,(28+27),60,(33+20),58,51,(28+21),(4+34),(25+91),55,59,(31+2),(5+51),(20+28),(10+106),(44+14),59,(17+15),(103+13),(13+35),38,53,(31+4),(95+21),53,116,(14+22),(12+26),(20+29),(23+11),(39+22),(40+9),35,110,(2+114),(51+62),(20+19)}), tostring(_olcxlmp)))
end
end
end
_aufkzlt4._qO0gbIi2:setItems(listCosmetics())
task._bkbzvrbn()
end
_nr0sffk6 = false
end)
end
local _inmyid4 showCosmetics()
_aufkzlt4._qO0gbIi2:setItems(listCosmetics())
build()
end
local _inmyid4 _aInjdada()
_fqsnIvk3 = true
_aufkzlt4._pqvtem6e:_jaqotuet(_pqvtem6e)
_aufkzlt4._aorzgtkp:_jaqotuet(_ecrprv4a[_1nIojOhe]._ujswipin._aorzgtkp == true)
_fqsnIvk3 = false
showWeapons()
showCosmetics()
end
local _inmyid4 _wgf1eye4(remake)
_0kjgyrjv = _ozvye01u.HttpService:JSONEncode(_ecrprv4a)
_aufkzlt4._libaon9u:_jaqotuet(_0kjgyrjv)
writeCache(_0kjgyrjv)
writeDisk(_0kjgyrjv)
_aInjdada()
if remake then
redress()
end
end
_aufkzlt4._qezlbfkq._jiyrdlkr = _inmyid4()
local _s1wc0bk7 = _ccgllqia.applyToAll(_ecrprv4a, _1nIojOhe, _pqvtem6e)
if not _s1wc0bk7 then
_O0kO1tpu._tvqupI13(_D({(13+42),53,58,(25+7),116,53,36,36,56,(40+5),(3+113),(30+5),(1+48),53,36,59,(11+47),(82+34),(19+20),(18+45),61,58,39,(36+80),32,(38+21),(15+101),(9+44),(5+51),56,(18+99)}))
return
end
_O0kO1tpu._tvqupI13(string.format(_D({(21+32),(1+35),36,56,61,49,48,(7+109),(112+1),(28+11),(92+18),116,(106+7),39,116,32,59,(25+91),(5+48),56,56,116,35,(25+24),(24+29),(33+3),59,58,39}), tostring(_pqvtem6e), tostring(_s1wc0bk7)))
_wgf1eye4(true)
end
_aufkzlt4._qezlbfkq._elpdpfks = _inmyid4()
_ccgllqia._elpdpfks(_ecrprv4a)
_pqvtem6e = _D({39,(9+54),61,58})
_wgf1eye4(true)
end
_benx0zbz:add(_inmyid4()
_aufkzlt4._qezlbfkq._jiyrdlkr, _aufkzlt4._qezlbfkq._elpdpfks = nil, nil
end)
_benx0zbz:add(_aufkzlt4._libaon9u:onChanged(_inmyid4(_ymOwsg89)
if _ymOwsg89 == _0kjgyrjv then
return
end
loadSaved(_ymOwsg89)
if not _lbc1gsk4 then
_lbc1gsk4 = true
_benx0zbz:spawn(_inmyid4()
task._bkbzvrbn()
_lbc1gsk4 = false
_aInjdada()
redress()
end)
end
_aInjdada()
end))
_edjrplep.listen(_benx0zbz, services, _inmyid4(_avvtjyi)
if _avvtjyi == _D({(23+6),32,(41+8),57,(16+5),48,(40+8),49,48}) or _avvtjyi == _D({(21+8),(31+1),49,(44+13),(4+2),49,57,(39+20),(28+6),49,(6+42)}) then
_benx0zbz:spawn(_inmyid4()
_ps01pier.restore()
task._bkbzvrbn()
_ps01pier.restore()
showWeapons()
end)
end
end)
_benx0zbz:add(_aufkzlt4._bzgvgfkn:onChanged(showWeapons))
_benx0zbz:add(_aufkzlt4._dxnfceko:onChanged(showCosmetics))
_benx0zbz:add(_aufkzlt4._pqvtem6e:onChanged(_inmyid4(_ymOwsg89)
if not _fqsnIvk3 and _ymOwsg89 and table.find(_ccgllqia.kinds, _ymOwsg89) then
_pqvtem6e = _ymOwsg89
_aInjdada()
end
end))
_benx0zbz:add(_aufkzlt4._aorzgtkp:onChanged(_inmyid4(_ymOwsg89)
if not _fqsnIvk3 and not _lbc1gsk4 then
_ecrprv4a[_1nIojOhe]._ujswipin._aorzgtkp = _ymOwsg89 and true or nil
_wgf1eye4(true)
end
end))
_benx0zbz:add(_aufkzlt4._s0py0ti4:onPressed(_inmyid4(_vwzrjwbd, secondary)
if not _ecrprv4a[_vwzrjwbd] then
return
end
if secondary then
_ccgllqia._wwrvacg6(_ecrprv4a, _vwzrjwbd, _pqvtem6e)
_wgf1eye4(true)
else
_1nIojOhe = _vwzrjwbd
_aufkzlt4._bzgvgfkn:_jaqotuet(_D({}))
_aInjdada()
end
end))
_benx0zbz:add(_aufkzlt4._qO0gbIi2:onPressed(_inmyid4(_vwzrjwbd)
if _vwzrjwbd == _hsjehrj5.RANDOM then
_ccgllqia.toggleRandom(_ecrprv4a, _1nIojOhe, _pqvtem6e)
else
_ccgllqia.choose(_ecrprv4a, _1nIojOhe, _pqvtem6e, _vwzrjwbd)
end
_aufkzlt4._bzgvgfkn:_jaqotuet(_D({}))
_wgf1eye4(_pqvtem6e ~= _D({50,(58+3),58,61,(2+37),(16+44),49,(28+10)}))
end))
_aInjdada()
redress()
end
return table.freeze(_gyctlajs)
end
_inmyid4 _phzj0I3.al()
local _aifzjs8 = _phzj0I3._lIferb1r.al
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.al = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _iqIkIn7u = _phzj0I3.F()
_phzj0I3.c()
_phzj0I3.m()
local _ozvye01u = _phzj0I3.k()
local _Oxxjelk8 = (4+1)
local _vtxcfI2d = 500
local _1f0zay9k = 2
local _inmyid4 _1llbqu1s()
local _emhIuhf0 = RaycastParams.new()
_emhIuhf0.FilterType = Enum.RaycastFilterType.Exclude
local _uwfOjzk9 = Vector3.new(0, -_vtxcfI2d, 0)
local _lklnqI2m = _inmyid4(_oplzeI2k, _nfrsyI27)
_emhIuhf0.FilterDescendantsInstances = _nfrsyI27 and {_nfrsyI27} or {}
local _aetztb2i = _ozvye01u.Workspace:Raycast(_oplzeI2k, _uwfOjzk9, _emhIuhf0)
return (_aetztb2i and {
_aetztb2i.Position.Y,
} or {nil})[1]
end
return {_lklnqI2m = _lklnqI2m}
end
local _zoeOrika = {}
_inmyid4 _zoeOrika._comdkOu9(_benx0zbz, _fIsIqdef, services, dependencies)
local _oIjOrb63 = dependencies or _1llbqu1s()
local _udaogg2r = Vector3.new(0, _Oxxjelk8, 0)
local _1gcvaOkb = CFrame.Angles(math.rad(90), 0, 0)
_iqIkIn7u._idpdOvah(_benx0zbz, services, _1f0zay9k, _inmyid4(_d1rbpo7s, _Ovhlfp39)
if not _fIsIqdef() then
return nil
end
local _rIzty03g = _d1rbpo7s.Position
local _lklnqI2m = _oIjOrb63._lklnqI2m(_rIzty03g, _Ovhlfp39.Parent)
local _qxmve1kc = (_lklnqI2m and {
(Vector3.new(_rIzty03g.X, _lklnqI2m - _Oxxjelk8, _rIzty03g.Z)),
} or {
(_rIzty03g - _udaogg2r),
})[1]
return CFrame.new(_qxmve1kc) * _1gcvaOkb
end)
end
return table.freeze(_zoeOrika)
end
_inmyid4 _phzj0I3.am()
local _aifzjs8 = _phzj0I3._lIferb1r.am
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.am = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
_phzj0I3._jeyndvjz()
local _gyctlajs = _phzj0I3.al()
local _inmyid4 cosmeticWindowMetrics()
local _dvvolhkd = workspace.CurrentCamera
local _obxqdqke = (_dvvolhkd and _dvvolhkd.ViewportSize) or Vector2.new(1280, 720)
local _dblxrrkf = false
pcall(_inmyid4()
_dblxrrkf = game:GetService(_D({1,(15+24),(44+5),(21+17),29,58,(3+33),33,32,(1+6),49,(2+36),34,61,(31+24),49})).TouchEnabled
end)
local _ycu1llkg = _dblxrrkf or _obxqdqke.X < 900

local _lylhklcs = _ycu1llkg and math.clamp(math._lklnqI2m(_obxqdqke.X * 0.72), 240, 320) or 420
local _xqvykgkh = 1
return _lylhklcs, _xqvykgkh, _ycu1llkg
end
local _emezloki,_vbsqbxkj = cosmeticWindowMetrics()
local _hdcwlzkk = (3+1)
local _lblIzfkl = {}
_inmyid4 _lblIzfkl.build(_zbabfq1b, _lzkrsoaj)
local _lylhklcs,_xqvykgkh = cosmeticWindowMetrics()
local _xvzOrckm = _zbabfq1b._xvzOrckm({
_wIxsgmpo = _D({23,59,39,57,(46+3),(8+24),(28+33),(50+5),116,(5+18),(48+12),53,58,(41+10),(48+1),38}),
_lylhklcs = _lylhklcs,
close = _inmyid4()
_lzkrsoaj:_jaqotuet(false)
end,
})
_lzkrsoaj:onChanged(_inmyid4(_ymOwsg89)
_xvzOrckm:_aInjdada(_ymOwsg89)
end)
_xvzOrckm:_aInjdada(_lzkrsoaj._ymOwsg89)
local _ofnbvx71 = _xvzOrckm._ofnbvx71
local _bzgvgfkn = _ofnbvx71:_chysopfd(_zbabfq1b._bexlogx(_D({(14+21),(41+8),53,(15+21),59,58,(1+120),50,61,(2+54),32,(21+28),(25+13)})), {
_mywbcx6 = _D({35,49,(6+47),36,(28+31),58,(39+77),50,61,56,32,(31+18),(31+7)}),
placeholder = _D({(28+23),38,(32+17),58,(30+23),(2+46),(23+26),(21+95),(21+35),(13+40),33,(52+6),55,60,(4+45),(36+2),(3+119),(86+36),122}),
captionGap = _hdcwlzkk,
})
local _s0py0ti4 = _ofnbvx71:_xbntxbq3({
_xqvykgkh = _xqvykgkh,
_wIxsgmpo = _gyctlajs._gglm00jp,
_mfukdleb = _D({(44+14),(8+51),(16+100),(12+23),49,(37+16),36,59,(14+44),(43+73),57,(49+4),32,55,(34+26),(36+13),39,(103+13),32,(41+19),(10+39),(69+47),50,(27+34),56,32,(3+46),38}),
})
_ofnbvx71:divider()
local _avvtjyi = _ofnbvx71:_ipkd1gor(_zbabfq1b._bexlogx(_D({(9+46),59,(28+11),57,(8+41),32,61,(52+3),(27+12),121,(49+8),59,48,(20+29)})), {
_mywbcx6 = _D({57,59,(3+45),49}),
_bbljwu86 = table._pgjgIl1q(_gyctlajs.KINDS),
default = _D({(18+21),(21+42),(52+9),(23+35)}),
tooltip = _D({(13+22),(13+47),(34+19),(24+8),116,63,61,(47+11),(28+20),116,(4+55),50,116,(8+47),59,39,57,49,32,61,55,116,(27+5),(42+17),(105+11),(35+20),60,(20+33),(55+3),(46+5),49}),
})
local _dxnfceko = _ofnbvx71:_chysopfd(_zbabfq1b._bexlogx(_D({55,(46+13),39,57,(21+28),(1+31),(2+59),55,(38+83),50,(15+46),56,(10+22),49,(18+20)})), {
_mywbcx6 = _D({55,(45+14),39,57,(43+6),32,(37+24),55,(75+41),50,(24+37),(55+1),32,(10+39),38}),
placeholder = _D({(21+17),49,48,(100+22),122,(65+57)}),
captionGap = _hdcwlzkk,
})
local _qO0gbIi2 = _ofnbvx71:_xbntxbq3({
_xqvykgkh = _xqvykgkh,
_wIxsgmpo = _gyctlajs._gglm00jp,
_mfukdleb = _D({(37+21),59,(76+40),55,59,(23+16),(12+45),(3+46),(4+28),61,(26+29),(61+55),(14+43),(32+21),32,(24+31),60,(20+29),(6+33),(11+105),(31+1),60,(8+41),(68+48),50,61,(3+53),(28+4),(31+18),(11+27)}),
})
local _aorzgtkp = _ofnbvx71:dependent(_inmyid4()
return _avvtjyi._ymOwsg89 == _D({(17+18),(20+18),(15+38),(15+21)})
end):_wwrvacg6(_zbabfq1b._bexlogx(_D({35,(1+37),(2+51),36,(47+74),(1+60),58,(6+28),(17+32),38,32,(40+9),48})), {
_mywbcx6 = _D({(2+59),(20+38),(23+11),(48+1),38,(22+10),(40+9),48}),
default = false,
tooltip = _D({(11+50),58,34,(7+42),38,(14+18),39,(37+79),(27+5),60,(3+46),116,(29+10),(40+9),(3+53),49,(38+17),32,49,48,116,35,38,(12+41),(22+14)}),
})
_ofnbvx71:divider()
local _qezlbfkq = {}
_ofnbvx71:_qkkqliob({
_mywbcx6 = _D({53,36,(9+27),56,(31+14),116,(6+33),(25+24),56,49,55,32,(12+37),48,116,32,59,(78+38),(29+24),56,(17+39)}),
doubleClick = true,
callback = _inmyid4()
local _jiyrdlkr = _qezlbfkq._jiyrdlkr
if _jiyrdlkr then
_jiyrdlkr()
end
end,
})
local _elpdpfks = _ofnbvx71:_qkkqliob({
_mywbcx6 = _D({38,(20+29),(1+38),(46+3),(27+5),116,32,59,116,48,(9+40),(3+47),53,(20+13),56,(21+11),39}),
doubleClick = true,
callback = _inmyid4()
local _elpdpfks = _qezlbfkq._elpdpfks
if _elpdpfks then
_elpdpfks()
end
end,
})
_elpdpfks:_qkkqliob({
_mywbcx6 = _D({(53+2),56,59,39,(32+17)}),
callback = _inmyid4()
_lzkrsoaj:_jaqotuet(false)
end,
})
_ofnbvx71:note(_D({38,(53+8),51,(24+36),(18+14),116,(9+46),56,(21+40),(33+22),(44+19),116,53,116,35,(12+37),(41+12),(18+18),59,58,(11+105),(29+3),59,116,(25+7),(37+22),51,(28+23),56,49,116,(27+5),(11+49),(8+41),116,39,63,(19+42),58,(87+29),55,60,53,(32+26),51,(42+7),38,(95+21),(44+6),59,38,(41+75),(31+30),(30+2),122}))
return {
_bzgvgfkn = _bzgvgfkn,
_s0py0ti4 = _s0py0ti4,
_dxnfceko = _dxnfceko,
_qO0gbIi2 = _qO0gbIi2,
_pqvtem6e = _avvtjyi,
_aorzgtkp = _aorzgtkp,
_libaon9u = _zbabfq1b._libaon9u(_D({55,(57+2),39,(17+40),(26+23),(12+20),(14+47),55,39,121,48,(37+16),32,53})),
_qezlbfkq = _qezlbfkq,
}
end
return table.freeze(_lblIzfkl)
end
_inmyid4 _phzj0I3.an()
local _aifzjs8 = _phzj0I3._lIferb1r.an
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.an = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _lblIzfkl = _phzj0I3.an()
local _vrotvhd8 = _phzj0I3.U()
_phzj0I3._jeyndvjz()
local _hfdwsrct = _phzj0I3.R()
_phzj0I3.al()
local _h1lokekt = {}
_inmyid4 _h1lokekt.build(_zbabfq1b)
local _wkkfeihi = _zbabfq1b._wkkfeihi(_D({(33+1),61,(15+24),33,53,(28+28),39}))
local _rapkahku = _wkkfeihi:tabbox(_D({(14+10),(26+23),50,(21+11)})):_wkkfeihi(_D({34,(27+34),49,(27+8),57,59,48,49,56}))
local _lzkrsoaj = _rapkahku:_wwrvacg6(_zbabfq1b._bexlogx(_D({55,59,(27+12),(29+28),(28+21),(9+23),(9+52),(36+19),39,(23+98),(16+23),(41+19),59,35})), {
_mywbcx6 = _D({39,(23+37),(18+41),(21+14),(115+1),(31+24),(57+2),39,57,(37+12),(29+3),61,55,39,116,55,(37+23),53,(35+23),51,49,(27+11)}),
default = false,
})
local _qO0gbIi2 = _lblIzfkl.build(_zbabfq1b, _lzkrsoaj)
local _ofnbvx71 = _wkkfeihi:groupbox(_D({6,61,(2+49),(38+22),32}), _D({(17+44),58,48,61,55,53,(2+30),59,38,(7+32)}))
local _inmyid4 _xdvqqrpi(_wwrvacg6, _bexlogx, _wIxsgmpo)
return _wwrvacg6:_xdvqqrpi(_zbabfq1b._bexlogx(_bexlogx), {
_wIxsgmpo = _wIxsgmpo,
default = Color3.new(1, 1, 1),
})
end
local _am0I0ekv = _ofnbvx71:_wwrvacg6(_zbabfq1b._bexlogx(_D({(39+22),(44+14),48,(59+2),55,(17+36),32,59,(8+30),121,57,53,58,(39+22),36,(7+26),(40+16),53,32,(14+35),48})), {
_mywbcx6 = _D({57,53,58,61,36,(24+9),56,(11+42),(13+19),49,(1+47)}),
default = true,
tooltip = _D({(38+23),(12+38),(16+100),(31+14),(11+48),(3+30),38,116,32,(37+16),(28+10),51,(5+44),(30+2),116,61,39,116,57,(19+34),(52+6),61,(25+11),33,(39+17),53,32,(29+20),(36+12),(17+103),116,32,60,61,39,116,(19+16),(56+5),(37+19),(55+1),(6+110),(17+22),(30+30),59,(30+5)}),
})
local _bvIylpkw = _xdvqqrpi(_am0I0ekv, _D({61,(46+12),48,(33+28),(16+39),53,32,59,38,121,57,53,58,61,36,(23+10),(45+11),(47+6),(12+20),(20+29),48,121,(32+23),59,56,59,38}), _D({(5+52),(17+36),(30+28),(12+49),36,(19+14),(24+32),53,32,(48+1),48,(53+63),55,(20+39),(33+23),(29+30),(9+29)}))
local _kmiliqkx = _ofnbvx71:_wwrvacg6(_zbabfq1b._bexlogx(_D({61,(46+12),(37+11),(22+39),(32+23),(29+24),32,(35+24),38,121,38,(2+51),51,49,54,(40+19),(26+6)})), {
_mywbcx6 = _D({38,(36+17),(15+36),49,54,(38+21),(21+11)}),
default = true,
tooltip = _D({(36+25),50,(80+36),38,53,51,(30+19),(18+36),(36+23),(17+15),(59+57),(9+52),(32+7),(16+100),(16+33),58,53,(14+40),(27+29),(15+34),(10+38),120,(23+93),(23+9),60,(39+22),39,(103+13),(20+15),(60+1),56,56,116,(20+19),(2+58),(43+16),(28+7)}),
})
local _rtOOhzky = _xdvqqrpi(_kmiliqkx, _D({(5+56),(49+9),48,(3+58),(32+23),(37+16),32,59,(2+36),121,38,(45+8),51,49,(27+27),(12+47),(14+18),(23+98),(25+7),49,(12+32),32,(110+11),(8+47),59,(43+13),59,(10+28)}), _D({(11+27),(16+37),51,49,54,59,32,(59+57),32,(19+30),44,32,(115+1),55,59,(8+48),(51+8),38}))
local _gqhuzlkz = _xdvqqrpi(_kmiliqkx, _D({61,58,48,61,55,(32+21),32,(45+14),38,(93+28),38,(10+43),51,49,(18+36),(18+41),32,(105+16),39,(28+4),(26+27),(4+28),(20+13),(13+26),(36+85),(43+12),59,56,59,(13+25)}), _D({(35+3),(2+51),51,(26+23),54,(19+40),(9+23),(29+87),(15+24),32,(47+6),32,(31+2),39,(88+28),55,59,(33+23),(21+38),38}))
local _klqlzvl0 = _ofnbvx71:dependent(_inmyid4()
return _kmiliqkx._ymOwsg89
end):multiDropdown(_zbabfq1b._bexlogx(_D({61,58,48,(40+21),(29+26),53,32,(48+11),38,(8+113),38,(31+22),(9+42),49,(7+47),59,(23+9),121,(36+3),(18+14),45,56,(46+3)})), {
_mywbcx6 = _D({38,(3+50),(42+9),(19+30),54,59,32,116,39,(31+1),45,56,(16+33)}),
_bbljwu86 = {
_D({(5+27),49,(5+39),32}),
_D({39,32,53,32,(16+17),39}),
},
default = {
_D({(36+3),(10+22),(2+51),(13+19),(9+24),39}),
_D({(15+17),(42+7),44,32}),
},
})
local _pcyIficq = _ofnbvx71:_wwrvacg6(_zbabfq1b._bexlogx(_D({(53+8),58,48,(24+37),55,53,32,59,(32+6),121,(48+5),57,(46+11),(9+50)})), {
_mywbcx6 = _D({53,57,(12+45),59}),
default = false,
})
local _spewpfl1 = _xdvqqrpi(_pcyIficq, _D({61,(41+17),(1+47),(6+55),(28+27),(14+39),32,59,(31+7),(15+106),(14+39),(51+6),(21+36),59,121,55,59,(27+29),(17+42),(32+6)}), _D({(24+29),57,57,59,(33+83),(21+34),(22+37),56,59,38}))
local _Iictbwl2 = _xdvqqrpi(_pcyIficq, _D({61,(10+48),(19+29),(49+12),(36+19),(15+38),(1+31),(51+8),(25+13),(11+110),(22+31),57,(18+39),59,121,48,61,(23+11),(33+28),(33+15),(34+15),(12+26),121,55,59,56,(4+55),(9+29)}), _D({48,61,(14+20),61,48,49,(9+29),(105+11),55,59,56,(36+23),38}))
local _dznh1ml3 = _xdvqqrpi(_pcyIficq, _D({61,58,(33+15),(36+25),(8+47),53,(23+9),59,(30+8),121,53,57,(20+37),(21+38),121,57,53,44,(107+14),(51+4),(53+6),56,59,38}), _D({57,(13+40),(40+4),116,53,(31+26),57,(36+23),(40+76),55,59,(20+36),(28+31),38}))
local _w0riOdl4 = _xdvqqrpi(_pcyIficq, _D({(1+60),(29+29),48,61,55,53,32,(30+29),(13+25),(56+65),(40+13),(41+16),(20+37),(32+27),(110+11),(17+21),(22+27),(23+16),49,(14+24),(25+9),49,121,55,(19+40),(36+20),(52+7),(23+15)}), _D({38,49,(37+2),49,(7+31),34,49,116,55,59,56,(29+30),(11+27)}))
local _aimIiul5 = _xdvqqrpi(_pcyIficq, _D({(26+35),(48+10),(4+44),61,55,53,32,(52+7),(36+2),(42+79),(6+47),57,(37+20),59,(37+84),49,(27+30),(35+1),32,(24+21),121,(15+40),59,(28+28),(25+34),(33+5)}), _D({49,(53+4),36,(20+12),45,(59+57),(44+11),59,(17+39),(19+40),(13+25)}))
local _sddrygl6 = _ofnbvx71:dependent(_inmyid4()
return _pcyIficq._ymOwsg89
end):multiDropdown(_zbabfq1b._bexlogx(_D({(16+45),58,(22+26),(33+28),55,53,(28+4),(15+44),(28+10),(37+84),(11+42),57,57,59,(83+38),39,(11+21),(3+42),56,49})), {
_mywbcx6 = _D({53,57,(47+10),(25+34),116,39,32,45,(16+40),49}),
_bbljwu86 = {
_D({53,(48+9),57,(52+7)}),
_D({57,53,44,(74+42),(18+35),(53+4),(4+53),59}),
_D({38,(47+2),39,49,38,34,49}),
_hfdwsrct.EMPTY,
},
default = {
_D({(42+11),(47+10),(55+2),(55+4)}),
_D({(35+3),(39+10),(29+10),49,38,(5+29),(42+7)}),
},
})
_ofnbvx71:divider()
local _iIlajjde = _ofnbvx71:_itagfds5(_zbabfq1b._bexlogx(_D({61,(37+21),48,(35+26),(7+48),(9+44),32,59,(2+36),121,(40+16),(30+19),(9+29),(26+10)})), {
_mywbcx6 = _D({56,(6+43),(30+8),(12+24)}),
default = 1,
min = 0.01,
max = 1,
rounding = 2,
_01mltds2 = _D({(10+34)}),
})
local _qO0xqvl7 = _ofnbvx71:_itagfds5(_zbabfq1b._bexlogx(_D({(51+10),58,(23+25),(27+34),(34+21),53,32,59,(30+8),121,59,50,(29+21),39,49,(3+29),(31+90),44})), {
_mywbcx6 = _D({(15+44),50,50,(24+15),49,(23+9),116,(22+22)}),
default = 0,
min = -(3+97),
max = (47+53),
rounding = 0,
increment = (4+1),
_01mltds2 = _D({36,44}),
tooltip = _D({39,(19+13),53,(2+36),(2+30),(68+48),59,50,(11+39),39,49,32,(55+61),(29+15)}),
})
local _z0talwl8 = _qO0xqvl7:_itagfds5(_zbabfq1b._bexlogx(_D({(24+37),(29+29),(9+39),(16+45),55,53,(9+23),(41+18),38,121,59,(31+19),50,(13+26),(28+21),32,121,45})), {
_mywbcx6 = _D({59,50,(37+13),(24+15),49,32,116,(7+38)}),
default = (20+5),
min = -100,
max = 100,
rounding = 0,
increment = (1+4),
_01mltds2 = _D({(2+34),44}),
tooltip = _D({39,32,(12+41),(17+21),32,(58+58),59,50,(23+27),39,(31+18),(11+21),(50+66),(6+39)}),
})
local _lijnnfb6 = _ofnbvx71:_ipkd1gor(_zbabfq1b._bexlogx(_D({61,(10+48),48,(30+31),55,(45+8),32,59,(11+27),(114+7),(29+3),49,(29+15),(2+30),(91+30),39,32,45,56,(25+24)})), {
_mywbcx6 = _D({(26+6),(3+46),44,(27+5),116,(8+31),(23+9),45,56,49}),
_bbljwu86 = {
_D({(2+54),59,35,(1+48),(21+17)}),
_D({33,(30+6),(4+32),(7+42),38}),
},
default = _D({(52+4),(26+33),(17+18),(11+38),38}),
})
local _rylioqdh = _ofnbvx71:multiDropdown(_zbabfq1b._bexlogx(_D({(5+56),(1+57),48,61,(41+14),53,32,(48+11),(35+3),(62+59),(12+24),(20+39),39,(54+7),(29+3),(43+18),(50+9),58})), {
_mywbcx6 = _D({(24+12),(33+26),(22+17),61,32,61,(22+37),(34+24)}),
_bbljwu86 = table._pgjgIl1q(_vrotvhd8.ANCHORS),
allowNull = true,
})
local _uhwlu0l9 = Color3.new(1, 1, 1)
local _gexmre6t = {
_am0I0ekv = true,
_bvIylpkw = _uhwlu0l9,
_kmiliqkx = true,
_klqlzvl0 = {},
ragebotTextColor = _uhwlu0l9,
ragebotStatusColor = _uhwlu0l9,
_pcyIficq = false,
_sddrygl6 = {},
_spewpfl1 = _uhwlu0l9,
_Iictbwl2 = _uhwlu0l9,
_dznh1ml3 = _uhwlu0l9,
_w0riOdl4 = _uhwlu0l9,
_aimIiul5 = _uhwlu0l9,
_lijnnfb6 = _D({56,(35+24),35,(45+4),38}),
_iIlajjde = 1,
_ddpy0j8c = Vector2.zero,
_rylioqdh = {},
}
return {
indicators = _inmyid4()
_gexmre6t._am0I0ekv, _gexmre6t._bvIylpkw = _am0I0ekv._ymOwsg89, _bvIylpkw._ymOwsg89
_gexmre6t._kmiliqkx, _gexmre6t._klqlzvl0 = _kmiliqkx._ymOwsg89, _klqlzvl0._ymOwsg89
_gexmre6t.ragebotTextColor, _gexmre6t.ragebotStatusColor = _rtOOhzky._ymOwsg89, _gqhuzlkz._ymOwsg89
_gexmre6t._pcyIficq, _gexmre6t._sddrygl6 = _pcyIficq._ymOwsg89, _sddrygl6._ymOwsg89
_gexmre6t._spewpfl1, _gexmre6t._Iictbwl2 = _spewpfl1._ymOwsg89, _Iictbwl2._ymOwsg89
_gexmre6t._dznh1ml3, _gexmre6t._w0riOdl4 = _dznh1ml3._ymOwsg89, _w0riOdl4._ymOwsg89
_gexmre6t._aimIiul5 = _aimIiul5._ymOwsg89
_gexmre6t._lijnnfb6 = _lijnnfb6._ymOwsg89 or _D({(36+20),(40+19),(13+22),(5+44),38})
_gexmre6t._iIlajjde, _gexmre6t._ddpy0j8c = _iIlajjde._ymOwsg89, Vector2.new(_qO0xqvl7._ymOwsg89, _z0talwl8._ymOwsg89)
_gexmre6t._rylioqdh = _rylioqdh._ymOwsg89
return _gexmre6t
end,
_qO0gbIi2 = _qO0gbIi2,
}
end
return table.freeze(_h1lokekt)
end
_inmyid4 _phzj0I3.ao()
local _aifzjs8 = _phzj0I3._lIferb1r.ao
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.ao = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _qqyjkg5c = _phzj0I3._aifzjs8()
local _cwcu0x6k = _phzj0I3._0vhiza85()
local _Olooty6x = _phzj0I3.B()
local _rleiun6y = _phzj0I3.C()
local _ajrcoea2 = _phzj0I3.L()
local _rqsfajbc = _phzj0I3.M()
local _vl0pmjbu = _phzj0I3.O()
_phzj0I3._jeyndvjz()
local _hfdwsrct = _phzj0I3.R()
local _pOobgghh = _phzj0I3.ae()
local _nklsz0dw = _phzj0I3.W()
local _szzolpex = _phzj0I3.ab()
local _djaufmd4 = _phzj0I3.T()
local _gyctlajs = _phzj0I3.al()
local _mtqbyifc = _phzj0I3.ac()
local _zoeOrika = _phzj0I3.am()
local _h1lokekt = _phzj0I3.ao()
local _joOmxpg1 = _phzj0I3.ad()
local _inmyid4 _comdkOu9(_rzlvogoa)
local _0wxek14y = _pOobgghh.build(_rzlvogoa._zbabfq1b)
local _grohklag = _rqsfajbc.build(_0wxek14y._hrukyfhy, _rzlvogoa._zbabfq1b)
local _l1ssakla = _h1lokekt.build(_rzlvogoa._zbabfq1b)
local _nfrsyI27 = _rleiun6y.build(_rzlvogoa._zbabfq1b)
_vl0pmjbu.always(_rzlvogoa, _D({(2+2),(35+24),39,(44+5),(113+3),(43+5),49,(4+51),(5+54),48,61,58,51,116,51,(2+31),53,(27+11),(42+6)}), _Olooty6x.guardDecoding)
_vl0pmjbu.always(_rzlvogoa, _D({3,49,53,(17+19),(7+52),58,39}), _joOmxpg1._comdkOu9, _0wxek14y.weaponSettings)
_vl0pmjbu.always(_rzlvogoa, _D({29,(55+3),48,61,(5+50),53,(28+4),59,(21+17)}), _hfdwsrct._comdkOu9, _l1ssakla.indicators, _rzlvogoa.services, _rzlvogoa.log)
_vl0pmjbu.always(_rzlvogoa, _D({7,63,61,58,116,(17+38),(28+32),53,58,51,49,38}), _gyctlajs._comdkOu9, _l1ssakla._qO0gbIi2, _rzlvogoa._zbabfq1b, _rzlvogoa.log, _rzlvogoa.services)
_vl0pmjbu.bind(_rzlvogoa, _0wxek14y.silentAim, _djaufmd4._comdkOu9, _0wxek14y._eOzsgk5h, _rzlvogoa.log, _rzlvogoa.services)
_vl0pmjbu.bind(_rzlvogoa, _0wxek14y.aimbot, _qqyjkg5c._comdkOu9, _0wxek14y._eOzsgk5h, _rzlvogoa.services)
_vl0pmjbu.bind(_rzlvogoa, _0wxek14y.triggerbot, _mtqbyifc._comdkOu9, _0wxek14y.triggerbotSettings)
_vl0pmjbu.bind(_rzlvogoa, _0wxek14y._uxyvxggw, _cwcu0x6k._comdkOu9, _rzlvogoa.services)
_vl0pmjbu.bind(_rzlvogoa, _0wxek14y._krw1cwh0, _nklsz0dw._comdkOu9, _0wxek14y.meleeReachSettings)
_vl0pmjbu.bind(_rzlvogoa, _0wxek14y._kmiliqkx, _szzolpex._comdkOu9, _0wxek14y.ragebotSettings, _rzlvogoa.services, _rzlvogoa._zbabfq1b._tvqupI13, _inmyid4(
)
return _grohklag._gexmre6t()._fIsIqdef
end)
_vl0pmjbu.bind(_rzlvogoa, _grohklag._grohklag, _ajrcoea2._comdkOu9, _grohklag._gexmre6t, _rzlvogoa.services)
_vl0pmjbu.bind(_rzlvogoa, _nfrsyI27._bpfidx70, _Olooty6x._comdkOu9, _nfrsyI27.antiAimSettings, _rzlvogoa.services)
_vl0pmjbu.bind(_rzlvogoa, _nfrsyI27._qyqbmh75, _zoeOrika._comdkOu9, _nfrsyI27.undergroundActive, _rzlvogoa.services)
end
local _iuhjee1h = {
_bexlogx = _D({(5+33),61,(16+18),(1+52),56,(13+26)}),
_lc1Old7n = _D({(5+1),29,(1+1),21,24,7}),
universeIds = {6035872082},
_obpit110 = {
_D({60,59,(56+3),63,50,33,58,(33+22),32,61,(8+51),(55+3)}),
_D({51,(18+31),(17+15),(7+31),(31+22),35,57,(8+41),(10+22),(42+11),32,(49+4),(53+1),56,(26+23)}),
},
_comdkOu9 = _comdkOu9,
}
return table.freeze(_iuhjee1h)
end
_inmyid4 _phzj0I3.ap()
local _aifzjs8 = _phzj0I3._lIferb1r.ap
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.ap = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
_phzj0I3._jeyndvjz()
return table.freeze({
games = table.freeze({
(_phzj0I3.ap()),
}),
_ijvybl1j = nil,
})
end
_inmyid4 _phzj0I3.aq()
local _aifzjs8 = _phzj0I3._lIferb1r.aq
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aq = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _1luar15 = _phzj0I3.a()
local _ozvye01u = _phzj0I3.k()
local _qh1wurlb = {}
_inmyid4 _qh1wurlb.validName(_lc1Old7n)
if not _lc1Old7n:match(_D({10,15,(56+57),(28+7),(102+14),(1+10),(87+26),(113+8),(2+7),15,(33+80),35,(115+1),11,(85+28),(2+119),113,122,(4+5),126,112})) or #_lc1Old7n > (36+28) or _lc1Old7n:match(_D({15,(29+84),122,(43+73),9,112})) then
return false
end
local _zlxqollc = (_lc1Old7n:match(_D({10,15,10,(85+28),122,(2+7),127})) or _lc1Old7n):upper()
return _zlxqollc ~= _D({23,27,26}) and _zlxqollc ~= _D({(3+1),6,26}) and _zlxqollc ~= _D({(10+11),1,(8+4)}) and _zlxqollc ~= _D({26,1,24}) and not _zlxqollc:match(_D({10,(9+14),(19+8),(8+17),15,101,(89+32),(68+41),(5+4),112})) and not _zlxqollc:match(_D({(8+2),24,4,0,(8+7),(91+10),121,(19+90),(1+8),(15+97)}))
end
local _inmyid4 ensure(_vayp0k95)
local _lwrlyk1x = _D({})
for _1axbll3f in _vayp0k95:gmatch(_D({(1+14),10,123,9,127}))do
_lwrlyk1x = (_lwrlyk1x == _D({}) and {_1axbll3f} or {
string.format(_D({113,(29+10),(25+98),(106+7),(4+35)}), tostring(_lwrlyk1x), tostring(_1axbll3f)),
})[1]
if not isfolder(_lwrlyk1x) then
makefolder(_lwrlyk1x)
end
end
end
_inmyid4 _qh1wurlb.prepare(_m1sx1uli)
local _ejdOdOk5 = nil
for _kurqhh2l, _vayp0k95 in _m1sx1uli do
local _olcxlmp = _1luar15.capture(ensure, _vayp0k95)
if _olcxlmp and not _ejdOdOk5 then
_ejdOdOk5 = string.format(_D({(19+36),59,33,56,48,(81+35),(33+25),(13+46),(20+12),116,57,(40+13),(27+36),(8+41),116,113,39,110,(36+80),(6+107),(25+14)}), tostring(_vayp0k95), tostring(_1luar15._fthmtz15(_olcxlmp)))
end
end
return _ejdOdOk5
end
_inmyid4 _qh1wurlb.seed(_lwrlyk1x, _ymOwsg89)
local _lzhdtO0,_xgsszkld = pcall(_inmyid4()
return isfile(_lwrlyk1x)
end)
if not _lzhdtO0 then
return string.format(_D({(32+23),(28+31),33,56,48,116,58,59,(3+29),(38+78),56,59,(8+51),63,(16+100),50,59,(1+37),116,(74+39),(37+2),110,(89+27),113,39}), tostring(_lwrlyk1x), tostring(_xgsszkld))
end
if _xgsszkld then
return nil
end
return _qh1wurlb.write(_lwrlyk1x, _ymOwsg89)
end
_inmyid4 _qh1wurlb.read(_lwrlyk1x)
local _lzhdtO0,_wlpbdscf = pcall(_inmyid4()
if not isfile(_lwrlyk1x) then
return nil
end
local _ymOwsg89 = _ozvye01u.HttpService:JSONDecode(readfile(_lwrlyk1x))
assert(_ymOwsg89 ~= nil, _D({32,60,(43+6),(35+81),50,61,(4+52),49,(111+5),(9+46),59,(13+45),(30+2),(26+27),61,(19+39),39,116,(12+18),7,(8+19),26,116,(45+13),33,(8+48),56}))
return _ymOwsg89
end)
if not _lzhdtO0 then
return nil, string.format(_D({(40+15),59,33,(12+44),48,(39+77),(3+55),(17+42),32,116,(28+10),49,(6+47),48,(38+78),(73+40),39,110,(63+53),(49+64),(22+17)}), tostring(_lwrlyk1x), tostring(_wlpbdscf))
end
return _wlpbdscf, nil
end
_inmyid4 _qh1wurlb.readRaw(_lwrlyk1x)
local _lzhdtO0,_wlpbdscf = pcall(_inmyid4()
if not isfile(_lwrlyk1x) then
return nil
end
return readfile(_lwrlyk1x)
end)
if not _lzhdtO0 then
return nil, string.format(_D({(34+21),59,(25+8),56,(7+41),(114+2),(42+16),59,(5+27),116,38,(23+26),53,48,(87+29),113,(15+24),(50+60),(15+101),113,39}), tostring(_lwrlyk1x), tostring(_wlpbdscf))
end
return _wlpbdscf, nil
end
_inmyid4 _qh1wurlb.writeRaw(_lwrlyk1x, _mywbcx6)
local _lzhdtO0,_olcxlmp = pcall(_inmyid4()
ensure(_lwrlyk1x:match(_D({(5+5),(90+34),(67+55),(19+107),(88+37),(73+50),15,10,(106+17),(3+6),(62+64),(83+29)})) or _D({}))
writefile(_lwrlyk1x, _mywbcx6)
end)
return (_lzhdtO0 and {nil} or {
string.format(_D({(49+6),59,(19+14),56,48,116,(20+38),(3+56),(4+28),116,(17+18),38,61,(9+23),49,116,113,(16+23),(102+8),(63+53),113,39}), tostring(_lwrlyk1x), tostring(_olcxlmp)),
})[1]
end
_inmyid4 _qh1wurlb.write(_lwrlyk1x, _ymOwsg89)
local _lzhdtO0,_olcxlmp = pcall(_inmyid4()
ensure(_lwrlyk1x:match(_D({(3+7),124,(82+40),(91+35),(27+98),123,15,(4+6),(66+57),9,126,(10+102)})) or _D({}))
writefile(_lwrlyk1x, _ozvye01u.HttpService:JSONEncode(_ymOwsg89))
end)
return (_lzhdtO0 and {nil} or {
string.format(_D({55,(37+22),33,(27+29),(40+8),116,58,59,(13+19),116,35,38,61,(20+12),49,116,(82+31),(36+3),(77+33),116,(52+61),(22+17)}), tostring(_lwrlyk1x), tostring(_olcxlmp)),
})[1]
end
_inmyid4 _qh1wurlb.delete(_lwrlyk1x)
local _lzhdtO0,_olcxlmp = pcall(_inmyid4()
if isfile(_lwrlyk1x) then
delfile(_lwrlyk1x)
end
end)
return (_lzhdtO0 and {nil} or {
string.format(_D({(27+28),59,(25+8),(50+6),48,116,58,59,32,116,(26+22),49,56,49,32,(48+1),(67+49),(21+92),(37+2),(13+97),116,113,(29+10)}), tostring(_lwrlyk1x), tostring(_olcxlmp)),
})[1]
end
_inmyid4 _qh1wurlb._qIrwqvlf(_vayp0k95)
local _lzhdtO0,_occytcle = pcall(_inmyid4()
if not isfolder(_vayp0k95) then
return {}
end
return listfiles(_vayp0k95)
end)
if not _lzhdtO0 then
return {}, string.format(_D({(11+44),59,(3+30),(22+34),(17+31),116,(42+16),59,32,116,56,61,39,(10+22),116,(19+94),(23+16),(19+91),(10+106),113,39}), tostring(_vayp0k95), tostring(_occytcle))
end
local _wlnpInjb = {}
for _kurqhh2l, _lwrlyk1x in _occytcle do
local _lc1Old7n = _lwrlyk1x:match('([^/\\]+)$')
if _lc1Old7n then
table.insert(_wlnpInjb, _lc1Old7n)
end
end
table._ezeOoxur(_wlnpInjb)
return _wlnpInjb, nil
end
_inmyid4 _qh1wurlb._wlnpInjb(_vayp0k95)
local _wlnpInjb = {}
for _kurqhh2l, _voe0muh in _qh1wurlb._qIrwqvlf(_vayp0k95)do
local _lc1Old7n = _voe0muh:match(_D({(4+6),124,(43+79),(61+66),(40+85),113,(9+113),(1+61),(1+38),59,(12+46),112}))
if _lc1Old7n and _qh1wurlb.validName(_lc1Old7n) then
table.insert(_wlnpInjb, _lc1Old7n)
end
end
return _wlnpInjb
end
_inmyid4 _qh1wurlb.isFile(_lwrlyk1x)
local _lzhdtO0,_hpcfct1o = pcall(_inmyid4()
return isfile(_lwrlyk1x)
end)
return _lzhdtO0 and _hpcfct1o
end
_inmyid4 _qh1wurlb.isFolder(_lwrlyk1x)
local _lzhdtO0,_hpcfct1o = pcall(_inmyid4()
return isfolder(_lwrlyk1x)
end)
if not _lzhdtO0 then
return false, string.format(_D({55,(5+54),(16+17),56,48,(61+55),(15+43),(37+22),(17+15),116,61,(16+42),(3+36),36,49,(47+8),32,116,113,(16+23),110,(25+91),113,39}), tostring(_lwrlyk1x), tostring(_hpcfct1o))
end
return _hpcfct1o, nil
end
_inmyid4 _qh1wurlb.removeEmpty(_lwrlyk1x)
local _lzhdtO0 = pcall(_inmyid4()
local _qIrwqvlf,_olcxlmp = _qh1wurlb._qIrwqvlf(_lwrlyk1x)
if not _olcxlmp and #_qIrwqvlf == 0 then
(delfolder)(_lwrlyk1x)
end
end)
return _lzhdtO0 and not _qh1wurlb.isFolder(_lwrlyk1x)
end
return table.freeze(_qh1wurlb)
end
_inmyid4 _phzj0I3.ar()
local _aifzjs8 = _phzj0I3._lIferb1r.ar
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.ar = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
return table.freeze({
_lc1Old7n = _D({(3+18),58,32,61,22,38,(32+21),(55+6),(27+31)}),
_wu1itwlq = _D({100,122,101,122,(3+97)}),
_vayp0k95 = _D({21,(1+57),32,61,22,38,(4+49),61,58}),
})
end
_inmyid4 _phzj0I3.as()
local _aifzjs8 = _phzj0I3._lIferb1r.as
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.as = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _g0rhxhlg = _phzj0I3.as()
local _0bprzblh = {}
_0bprzblh.LAYOUT = (1+1)
_inmyid4 _0bprzblh._Ovhlfp39()
return _g0rhxhlg._vayp0k95
end
_inmyid4 _0bprzblh._gexmre6t()
return string.format(_D({(9+104),39,123,(15+24),(33+16),(26+6),32,61,58,(25+26),(26+13),(105+17),(32+30),(10+29),59,58}), tostring(_g0rhxhlg._vayp0k95))
end
_inmyid4 _0bprzblh._vwzrjwbd(scriptId)
assert(scriptId:match(_D({10,15,(51+2),(72+49),50,100,121,(103+6),(5+4),(44+83),(92+20)})), _D({(18+11),(12+46),(21+13),53,(29+27),(10+51),(7+41),(109+7),(16+23),(25+30),38,(49+12),36,(6+26),116,29,16,116,(16+34),(42+17),(8+30),(93+23),53,(13+103),39,53,(30+4),49,(6+42),116,63,(41+8),45,(16+100),36,53,32,(54+6)}))
return string.format(_D({(43+70),(25+14),123,(27+36),49,45,39,(82+41),(61+52),39,122,(28+4),44,(9+23)}), tostring(_g0rhxhlg._vayp0k95), tostring(scriptId))
end
_inmyid4 _0bprzblh._hsjp1bv4()
return string.format(_D({113,(34+5),123,32,(38+22),(47+2),57,49,(13+26)}), tostring(_g0rhxhlg._vayp0k95))
end
_inmyid4 _0bprzblh._wdejlhmj(_lc1Old7n)
return string.format(_D({113,39,(47+76),113,39,(81+41),(30+32),(34+5),59,58}), tostring(_0bprzblh._hsjp1bv4()), tostring(_lc1Old7n))
end
_inmyid4 _0bprzblh.games()
return string.format(_D({(22+91),(19+20),(10+113),51,53,57,49,(1+38)}), tostring(_g0rhxhlg._vayp0k95))
end
_inmyid4 _0bprzblh.configs(game)
return string.format(_D({(9+104),39,(48+75),(3+110),39,(110+13),(6+49),(2+57),(33+25),50,61,51,(13+26)}), tostring(_0bprzblh.games()), tostring(game))
end
_inmyid4 _0bprzblh.config(game, _lc1Old7n)
return string.format(_D({113,39,123,113,39,(22+100),(49+13),39,(35+24),(11+47)}), tostring(_0bprzblh.configs(game)), tostring(_lc1Old7n))
end
_inmyid4 _0bprzblh._m1sx1uli(game)
local _m1sx1uli = {
_g0rhxhlg._vayp0k95,
_0bprzblh._hsjp1bv4(),
_0bprzblh.games(),
}
if game then
table.insert(_m1sx1uli, string.format(_D({113,39,(106+17),(112+1),39}), tostring(_0bprzblh.games()), tostring(game)))
table.insert(_m1sx1uli, _0bprzblh.configs(game))
end
return _m1sx1uli
end
return table.freeze(_0bprzblh)
end
_inmyid4 _phzj0I3._rOvzfm4q()
local _aifzjs8 = _phzj0I3._lIferb1r._rOvzfm4q
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r._rOvzfm4q = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _1luar15 = _phzj0I3.a()
local _qh1wurlb = _phzj0I3.ar()
local _0bprzblh = _phzj0I3._rOvzfm4q()
local _bczrktlj = {}
local _xl1q0glk = table.freeze({
_hsjp1bv4 = true,
games = true,
})
local _inmyid4 move(game, _lc1Old7n, _wpaajylo)
local _oplzeI2k,_eexnetll = string.format(_D({113,(18+21),123,113,39}), tostring(_wpaajylo), tostring(_lc1Old7n)), _0bprzblh.config(game, (_lc1Old7n:gsub(_D({(82+31),122,(4+58),(14+25),(18+41),58,112}), _D({}))))
local _mywbcx6,_y0Oi1slm = _qh1wurlb.readRaw(_oplzeI2k)
if not _mywbcx6 then
return _y0Oi1slm
end
local _ceftqfij,_pycfttln = _qh1wurlb.readRaw(_eexnetll)
if _pycfttln then
return _pycfttln
end
if _ceftqfij ~= nil then
if _ceftqfij == _mywbcx6 then
return _qh1wurlb.delete(_oplzeI2k)
end
return string.format(
[[the _0kjgyrjv config _rOvzfm4q %_dheuupb9 differs _oplzeI2k %_dheuupb9; both files were _mlmzzlft]], tostring(_eexnetll), tostring(_oplzeI2k))
end
local _olcxlmp = _qh1wurlb.writeRaw(_eexnetll, _mywbcx6)
if _olcxlmp then
return _olcxlmp
end
if _qh1wurlb.readRaw(_eexnetll) ~= _mywbcx6 then
return string.format(_D({(22+10),60,(48+1),116,(1+54),(46+13),36,(39+6),(11+105),59,50,(90+26),(27+86),39,(96+20),48,(19+40),(43+6),(16+23),(110+6),58,(16+43),(22+10),116,57,53,32,55,60,116,61,32}), tostring(_oplzeI2k))
end
return _qh1wurlb.delete(_oplzeI2k)
end
local _inmyid4 moveGame(game, _ypIkldlr)
local _wpaajylo = string.format(_D({(36+77),39,(39+84),113,39,123,(22+33),59,58,50,(14+47),(45+6),39}), tostring(_0bprzblh._Ovhlfp39()), tostring(game))
local _qIrwqvlf,_jzijsmlp = _qh1wurlb._qIrwqvlf(_wpaajylo)
if _jzijsmlp then
table.insert(_ypIkldlr, _jzijsmlp)
return
end
for _kurqhh2l, _lc1Old7n in _qIrwqvlf do
if _lc1Old7n:match(_D({113,122,(48+14),(8+31),59,(13+45),(66+46)})) then
local _olcxlmp = move(game, _lc1Old7n, _wpaajylo)
if _olcxlmp then
table.insert(_ypIkldlr, _olcxlmp)
end
end
end
if _qh1wurlb.removeEmpty(_wpaajylo) then
_qh1wurlb.removeEmpty(string.format(_D({113,(7+32),123,113,39}), tostring(_0bprzblh._Ovhlfp39()), tostring(game)))
end
end
_inmyid4 _bczrktlj._wu1itwlq(_gexmre6t)
return (type(_gexmre6t) == _D({(11+21),(50+3),54,(38+18),(26+23)}) and type(_gexmre6t._wu1itwlq) == _D({58,33,57,54,49,38}) and {
_gexmre6t._wu1itwlq,
} or {1})[1]
end
_inmyid4 _bczrktlj._benx0zbz()
local _gexmre6t,_y0Oi1slm = _qh1wurlb.read(_0bprzblh._gexmre6t())
if _y0Oi1slm then
return _y0Oi1slm
end
if _gexmre6t ~= nil and type(_gexmre6t) ~= _D({(7+25),(27+26),(8+46),56,49}) then
return
[[Saved _gexmre6t are not a JSON object; migration _jo1sghpz not _wn0u1w7d]]
end
if type(_gexmre6t) == _D({(15+17),53,(12+42),(24+32),49}) and _gexmre6t._wu1itwlq ~= nil then
local _wu1itwlq = _gexmre6t._wu1itwlq
if type(_wu1itwlq) ~= _D({(6+52),(13+20),57,(20+34),49,38}) or _wu1itwlq < 1 or _wu1itwlq % 1 ~= 0 then
return
[[Saved _gexmre6t have an invalid _cfybzjms _wu1itwlq; migration _jo1sghpz not _wn0u1w7d]]
end
end
if _bczrktlj._wu1itwlq(_gexmre6t) >= _0bprzblh.LAYOUT then
return nil
end
local _ypIkldlr = {}
local _olcxlmp = _1luar15.capture(_inmyid4()
local _qIrwqvlf,_jzijsmlp = _qh1wurlb._qIrwqvlf(_0bprzblh._Ovhlfp39())
if _jzijsmlp then
table.insert(_ypIkldlr, _jzijsmlp)
return
end
for _kurqhh2l, game in _qIrwqvlf do
if not _xl1q0glk[game] then
local _xgsszkld,_yguc1mls = _qh1wurlb.isFolder(string.format(_D({113,39,123,113,(33+6),123,55,59,(20+38),50,61,51,39}), tostring(_0bprzblh._Ovhlfp39()), tostring(game)))
if _yguc1mls then
table.insert(_ypIkldlr, _yguc1mls)
elseif _xgsszkld then
moveGame(game, _ypIkldlr)
end
end
end
end)
if _olcxlmp then
table.insert(_ypIkldlr, _1luar15._fthmtz15(_olcxlmp))
end
if #_ypIkldlr > 0 then
return string.format(_D({(15+24),59,(52+5),(31+18),116,(15+24),(7+46),34,49,(47+1),116,50,(24+37),56,(18+31),(21+18),(15+101),55,(10+49),33,56,48,(66+50),58,59,(4+28),116,54,49,(88+28),57,(18+41),(7+27),(36+13),(3+45),116,(24+8),(58+1),116,32,60,(22+27),(23+93),58,49,35,116,56,(11+42),45,(3+56),33,(18+14),(50+60),116,(33+80),(4+35)}), tostring(table.concat(_ypIkldlr, _D({(67+44),(47+69)}))))
end
if type(_gexmre6t) == _D({(8+24),(37+16),(11+43),56,49}) then
_gexmre6t._wu1itwlq = _0bprzblh.LAYOUT
return _qh1wurlb.write(_0bprzblh._gexmre6t(), _gexmre6t)
end
return nil
end
return table.freeze(_bczrktlj)
end
_inmyid4 _phzj0I3.au()
local _aifzjs8 = _phzj0I3._lIferb1r.au
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.au = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _qh1wurlb = _phzj0I3.ar()
local _g0rhxhlg = _phzj0I3.as()
local _bczrktlj = _phzj0I3.au()
local _0bprzblh = _phzj0I3._rOvzfm4q()
_phzj0I3.f()
local _ozvye01u = _phzj0I3.k()
local _vfeivilt = table.freeze({
_D({51,(21+28),(21+11),(38+13),49,(8+50),34}),
_D({(18+33),49,32,60,33,61}),
})
local _akdnqllu = table.freeze({
_D({38,49,53,(3+45),(3+47),(39+22),56,49}),
_D({35,38,(41+20),(9+23),(44+5),(43+7),61,56,(36+13)}),
_D({61,39,50,61,(51+5),49}),
_D({61,(3+36),(1+49),(18+41),(14+42),48,(19+30),38}),
_D({(35+22),(47+6),63,49,(37+13),(36+23),(12+44),(15+33),49,38}),
_D({(1+55),61,39,32,50,(49+12),(52+4),(34+15),(3+36)}),
_D({48,49,(43+13),50,61,(21+35),49}),
})
local _przfbrlv = _D({11,11,23,(3+3),1,12,(8+3),7,17,7,(1+6),(21+8),(26+1),26,11,2,(98+3)})
local _inmyid4 claimSlot(_unImbsd1)
if _unImbsd1[_przfbrlv] == nil then
_unImbsd1[_przfbrlv] = {}
end
local _ltyurt1d = _unImbsd1[_przfbrlv]
assert(type(_ltyurt1d) == _D({(5+27),(18+35),(53+1),(50+6),49}), string.format(_D({0,60,(39+10),(50+66),(67+46),39,116,(19+20),(2+47),39,(17+22),61,59,58,(108+8),(30+9),(8+48),59,(2+30),116,60,59,(40+16),48,39,116,53,(4+54),(20+96),(54+7),58,55,59,(11+46),(22+14),53,(7+25),(10+51),54,(54+2),49,116,(4+30),(27+26),(5+51),33,(45+4)}), tostring(_g0rhxhlg._lc1Old7n)))
assert(_ltyurt1d._vuzIbe1n == nil or (type(_ltyurt1d._vuzIbe1n) == _D({(18+14),(42+11),(46+8),(55+1),(22+27)}) and type(_ltyurt1d._vuzIbe1n._ptmlz07l) == _D({(48+2),33,(37+21),(14+41),32,(40+21),(19+40),(13+45)})), string.format(_D({(19+2),58,116,61,(39+19),55,(32+27),57,36,(6+47),32,(33+28),(20+34),(22+34),49,116,113,(12+27),(22+94),39,49,39,39,(53+8),(46+13),(23+35),116,61,39,(4+112),(13+25),(32+1),(47+11),58,(31+30),(34+24),(11+40),(14+97),116,(27+6),58,56,59,(42+11),(30+18),(90+26),(59+2),(7+25),(65+51),50,(53+8),(1+37),39,(12+20)}), tostring(_g0rhxhlg._lc1Old7n)))
return _ltyurt1d
end
local _inmyid4 executorName(_unImbsd1)
if type(_unImbsd1.identifyexecutor) ~= _D({(25+25),(5+28),(42+16),55,(24+8),61,59,58}) then
return _D({1,(10+48),(57+6),58,(51+8),(17+18),58,(90+26),49,44,49,(38+17),33,32,59,38})
end
local _lzhdtO0,_lc1Old7n,_wu1itwlq = pcall(_unImbsd1.identifyexecutor)
if not _lzhdtO0 or type(_lc1Old7n) ~= _D({(15+24),32,38,(40+21),58,(48+3)}) then
return _D({1,(23+35),(60+3),(49+9),(49+10),35,58,(31+85),(12+37),44,49,(40+15),(12+21),(9+23),59,(33+5)})
end
return (type(_wu1itwlq) == _D({39,(6+26),(27+11),(19+42),(53+5),51}) and _wu1itwlq ~= _D({}) and {
string.format(_D({(4+109),39,116,(7+106),39}), tostring(_lc1Old7n), tostring(_wu1itwlq)),
} or {_lc1Old7n})[1]
end
local _inmyid4 experienceName()
local _lzhdtO0,_gwwgpilw = pcall(_inmyid4()
return _ozvye01u.MarketplaceService:GetProductInfoAsync(game.PlaceId)
end)
return (_lzhdtO0 and type(_gwwgpilw) == _D({(12+20),(39+14),(35+19),(6+50),49}) and type(_gwwgpilw.Name) == _D({39,(19+13),(36+2),(57+4),58,(8+43)}) and {
_gwwgpilw.Name,
} or {
game.Name,
})[1]
end
local _fbvaiclx = {}
_inmyid4 _fbvaiclx.inspect(_unImbsd1)
local _scdjllz = {}
for _kurqhh2l, _lc1Old7n in _vfeivilt do
if type(_unImbsd1[_lc1Old7n]) ~= _D({50,33,58,(39+16),(21+11),61,59,58}) then
table.insert(_scdjllz, _lc1Old7n)
end
end
local _eykzngly = true
for _kurqhh2l, _lc1Old7n in _akdnqllu do
if type(_unImbsd1[_lc1Old7n]) ~= _D({(38+12),33,(41+17),(42+13),(25+7),61,(24+35),58}) then
_eykzngly = false
break
end
end
return {
_scdjllz = _scdjllz,
_eykzngly = _eykzngly,
}
end
_inmyid4 _fbvaiclx.supports(_unImbsd1, _lc1Old7n)
local _ymOwsg89 = _unImbsd1
for _1axbll3f in (string.format(_D({(74+39),(5+34),(86+36)}), tostring(_lc1Old7n))):gmatch(_D({124,(8+7),(5+5),122,(7+2),126,(24+101),(65+48),122}))do
if type(_ymOwsg89) ~= _D({(20+12),53,(48+6),(40+16),49}) or not _1axbll3f:match(_D({(4+6),(3+12),113,(18+35),11,(2+7),15,113,(16+19),11,(1+8),(1+125),(2+110)})) then
return false
end
_ymOwsg89 = _ymOwsg89[_1axbll3f]
end
return type(_ymOwsg89) == _D({(11+39),(30+3),(57+1),55,(9+23),(44+17),(16+43),58}) or type(_ymOwsg89) == _D({(13+19),53,(36+18),56,(3+46)})
end
_inmyid4 _fbvaiclx.connect()
assert(type(getgenv) == _D({(38+12),33,(28+30),(7+48),32,(25+36),(35+24),(55+3)}), string.format(_D({113,(22+17),(110+6),(13+25),(47+2),(5+32),(28+5),(58+3),38,(7+42),39,116,(11+42),(20+38),116,49,44,(35+14),(50+5),33,32,(43+16),38,116,(20+15),(24+37),32,(47+13),116,51,49,(29+3),51,49,(26+32),34}), tostring(_g0rhxhlg._lc1Old7n)))
local _unImbsd1 = getgenv()
local _tlwnpalz = _fbvaiclx.inspect(_unImbsd1)
assert(#_tlwnpalz._scdjllz == 0, string.format(_D({25,61,39,(2+37),(10+51),58,(30+21),(75+41),(46+3),44,49,(30+25),(26+7),(3+29),(7+52),38,(14+102),(2+19),4,29,39,110,(86+30),113,39}), tostring(table.concat(_tlwnpalz._scdjllz, _D({(92+28),(86+30)})))))
if not game:IsLoaded() then
game.Loaded:Wait()
end
local _inmyid4 log(_bjkjri7)
warn(string.format(_D({(12+3),113,(2+37),9,(40+76),113,39}), tostring(_g0rhxhlg._lc1Old7n), tostring(_bjkjri7)))
end
local _gwwgpilw = {
placeId = game.PlaceId,
universeId = game.GameId,
_lc1Old7n = game.Name,
}
return {
_ltyurt1d = claimSlot(_unImbsd1),
game = _gwwgpilw,
executor = executorName(_unImbsd1),
_eykzngly = _tlwnpalz._eykzngly,
initialize = _inmyid4(_Oldexx20)
_Oldexx20:spawn(_inmyid4()
_gwwgpilw._lc1Old7n = experienceName()
end)
end,
supports = _inmyid4(_lc1Old7n)
return _fbvaiclx.supports(_unImbsd1, _lc1Old7n)
end,
prepare = _inmyid4(_qsnewa1p)
if not _tlwnpalz._eykzngly then
return nil
end
local _olcxlmp = _qh1wurlb.prepare(_0bprzblh._m1sx1uli(_qsnewa1p))
if _qsnewa1p == nil then
_olcxlmp = _olcxlmp or _bczrktlj._benx0zbz()
end
return _olcxlmp or _qh1wurlb.seed(_0bprzblh._gexmre6t(), {
_wu1itwlq = _0bprzblh.LAYOUT,
})
end,
_bkbzvrbn = _inmyid4(_ugnpmxc4)
task._bkbzvrbn(_ugnpmxc4)
end,
log = log,
}
end
return table.freeze(_fbvaiclx)
end
_inmyid4 _phzj0I3.av()
local _aifzjs8 = _phzj0I3._lIferb1r.av
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.av = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _1luar15 = _phzj0I3.a()
local _Inoqddm0 = 1
local _IcqjiOm1 = {}
_inmyid4 _IcqjiOm1.new()
return {_0vssbb5q = {}}
end
_inmyid4 _IcqjiOm1.add(_mizcOluy, _boxulom2)
assert(not _mizcOluy._0vssbb5q[_boxulom2._bexlogx], string.format(_D({27,(8+28),32,61,(11+48),(39+19),116,(52+9),(37+11),(87+29),(81+37),(72+41),(27+12),118,116,61,39,116,53,56,38,49,53,(23+25),45,116,33,(30+9),49,(8+40)}), tostring(_boxulom2._bexlogx)))
_mizcOluy._0vssbb5q[_boxulom2._bexlogx] = _boxulom2
end
_inmyid4 _IcqjiOm1.save(_mizcOluy, only, into)
local _0kjgyrjv = into or {
_wu1itwlq = _Inoqddm0,
_0vssbb5q = {},
}
for _bexlogx, _boxulom2 in _mizcOluy._0vssbb5q do
if not only or only[_bexlogx] then
local _lzhdtO0,_ymOwsg89 = pcall(_boxulom2.save)
if _lzhdtO0 then
_0kjgyrjv._0vssbb5q[_bexlogx] = _ymOwsg89
end
end
end
return _0kjgyrjv
end
_inmyid4 _IcqjiOm1.load(_mizcOluy, _0kjgyrjv, only)
if type(_0kjgyrjv) ~= _D({(21+11),(33+20),54,56,49}) or type(_0kjgyrjv._0vssbb5q) ~= _D({(11+21),53,54,(25+31),49}) then
return _D({61,32,116,61,39,(12+104),58,59,32,116,(41+12),(80+36),39,53,(12+22),49,48,(39+77),55,(6+53),(47+11),50,61,51})
end
if _0kjgyrjv._wu1itwlq ~= _Inoqddm0 then
return string.format(_D({(5+56),32,(103+13),(22+13),(47+6),39,(94+22),(19+20),53,34,49,48,(38+78),(33+28),(15+43),116,56,(20+33),45,59,(16+17),32,116,113,(32+7),(33+87),116,35,(44+16),61,(20+35),(21+39),(29+87),(16+16),(19+41),61,39,116,(31+3),49,38,39,61,(37+22),58,(46+70),(39+16),53,(3+55),58,(51+8),(9+23),(14+102),38,49,(13+40),48}), tostring(_0kjgyrjv._wu1itwlq))
end
local _ejdOdOk5 = {}
for _bexlogx, _ymOwsg89 in _0kjgyrjv._0vssbb5q do
local _boxulom2 = (type(_bexlogx) == _D({39,(4+28),(28+10),61,58,(47+4)}) and {
_mizcOluy._0vssbb5q[_bexlogx],
} or {nil})[1]
if _boxulom2 and (not only or only[_bexlogx]) then
local _olcxlmp = _1luar15.capture(_boxulom2.load, _ymOwsg89)
if _olcxlmp then
table.insert(_ejdOdOk5, _bexlogx)
end
end
end
if #_ejdOdOk5 > 0 then
table._ezeOoxur(_ejdOdOk5)
return string.format(_D({(24+8),60,(5+44),(8+31),49,116,(32+2),(4+49),56,33,49,39,(13+103),(4+51),(42+17),(26+7),(30+26),(43+5),116,58,59,(15+17),(27+89),54,49,116,(25+28),36,36,56,(20+41),(7+42),(33+15),(42+68),116,(42+71),(5+34)}), tostring(table.concat(_ejdOdOk5, _D({120,(100+16)}))))
end
return nil
end
return table.freeze(_IcqjiOm1)
end
_inmyid4 _phzj0I3.aw()
local _aifzjs8 = _phzj0I3._lIferb1r.aw
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aw = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _1luar15 = _phzj0I3.a()
local _ideorrm3 = {}
_inmyid4 _ideorrm3.new(_bplhsef)
local _qIrwqvlf = {}
local _azssmmm4 = {
connect = _inmyid4(_kurqhh2l, listener)
local _voe0muh = {
listener = listener,
_l1kaiwv9 = true,
}
table.insert(_qIrwqvlf, _voe0muh)
return _inmyid4()
_voe0muh._l1kaiwv9 = false
local _rOvzfm4q = table.find(_qIrwqvlf, _voe0muh)
if _rOvzfm4q then
table.remove(_qIrwqvlf, _rOvzfm4q)
end
end
end,
fire = _inmyid4(_kurqhh2l, ...)
for _kurqhh2l, _voe0muh in table._pgjgIl1q(_qIrwqvlf)do
if _voe0muh._l1kaiwv9 then
local _olcxlmp = _1luar15.capture(_voe0muh.listener,
...)
if _olcxlmp then
pcall(_bplhsef, _olcxlmp)
end
end
end
end,
}
return _azssmmm4
end
return table.freeze(_ideorrm3)
end
_inmyid4 _phzj0I3.ax()
local _aifzjs8 = _phzj0I3._lIferb1r.ax
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.ax = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
_phzj0I3.b()
local _IcqjiOm1 = _phzj0I3.aw()
local _ideorrm3 = _phzj0I3.ax()
local _ziyrnsm5 = {}
_inmyid4 _ziyrnsm5.new(_mizcOluy, _bexlogx, default, _bplhsef)
local _wgf1eye4 = _ideorrm3.new(_bplhsef)
local _libaon9u = {
_bexlogx = _bexlogx,
_ymOwsg89 = default,
_jaqotuet = _inmyid4(self, _ymOwsg89)
if _ymOwsg89 == self._ymOwsg89 then
return
end
self._ymOwsg89 = _ymOwsg89
_wgf1eye4:fire(_ymOwsg89)
end,
onChanged = _inmyid4(_kurqhh2l, callback)
return _wgf1eye4:connect(callback)
end,
}
_IcqjiOm1.add(_mizcOluy, {
_bexlogx = _bexlogx,
save = _inmyid4()
return _libaon9u._ymOwsg89
end,
load = _inmyid4(_0kjgyrjv)
if type(_0kjgyrjv) == _D({39,32,(23+15),(23+38),(40+18),(11+40)}) then
_libaon9u:_jaqotuet(_0kjgyrjv)
end
end,
})
return _libaon9u
end
return table.freeze(_ziyrnsm5)
end
_inmyid4 _phzj0I3.ay()
local _aifzjs8 = _phzj0I3._lIferb1r.ay
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.ay = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _lwkbI1d = _phzj0I3.c()
local _ozvye01u = _phzj0I3.k()
local _jcynmom6 = {}
local _1lfau1m7
_inmyid4 _jcynmom6.new(_Oldexx20, _nnvb1u4x, _ycu1llkg)
local _ndriwhm8 = _lwkbI1d._0Ocjin9x(_Oldexx20, Instance.new(_D({18,38,53,(17+40),49})))
_ndriwhm8.BackgroundColor3 = Color3.new(0, 0, 0)
_ndriwhm8.BackgroundTransparency = 1
_ndriwhm8.BorderSizePixel = 0
_ndriwhm8.Size = UDim2.fromScale(1, 1)
_ndriwhm8.ZIndex = 0
_ndriwhm8.Visible = false
_ndriwhm8.Parent = _nnvb1u4x
local _aafwinm9 = {
_Oldexx20 = _Oldexx20,
_gexmre6t = {
enabled = true,
_xdvqqrpi = Color3.new(0, 0, 0),
_qIgyuqn9 = 0.(4+3),
_Oiwvrqma = _ycu1llkg and 0 or (8+7),
_rjcIjpua = 0,
_lOkrOImg = 0,
_hidqjqr3 = 0,
},
open = false,
_ndriwhm8 = _ndriwhm8,
_Oiwvrqma = nil,
_lij0jemb = nil,
}
_Oldexx20:add(_inmyid4()
_aafwinm9.open = false
_aafwinm9._ndriwhm8.Visible = false
end)
_Oldexx20:add(_inmyid4()
local _Oiwvrqma = _aafwinm9._Oiwvrqma
_aafwinm9._Oiwvrqma = nil
if _Oiwvrqma then
_Oiwvrqma:Destroy()
end
end)
_Oldexx20:add(_inmyid4()
local _lij0jemb = _aafwinm9._lij0jemb
_aafwinm9._lij0jemb = nil
if _lij0jemb then
_lij0jemb:Destroy()
end
end)
_Oldexx20:connect(_ozvye01u.Workspace:GetPropertyChangedSignal(_D({23,(27+6),(7+31),(36+2),49,(15+43),(31+1),(17+6),53,(43+14),(30+19),38,(50+3)})), _inmyid4(
)
_1lfau1m7(_aafwinm9)
end)
return _aafwinm9
end
local _inmyid4 _mlmzzlft(_vuzIbe1n, class)
if _vuzIbe1n then
if _vuzIbe1n.Parent then
return _vuzIbe1n
end
_vuzIbe1n:Destroy()
end
local _wOddxb22 = Instance.new(class)
local _lzhdtO0,_olcxlmp = pcall(_inmyid4()
_wOddxb22.Name = _D({8,(95+5)})
end)
if not _lzhdtO0 then
_wOddxb22:Destroy()
error(_olcxlmp, 0)
end
return _wOddxb22
end
_1lfau1m7 = _inmyid4(_aafwinm9)
local _gexmre6t = _aafwinm9._gexmre6t
local _ahpsfpmc = _aafwinm9.open and _gexmre6t.enabled
local _udojzw49 = _ozvye01u.Workspace.CurrentCamera or _ozvye01u.Lighting
if _ahpsfpmc and (_gexmre6t._rjcIjpua ~= 0 or _gexmre6t._lOkrOImg ~= 0 or _gexmre6t._hidqjqr3 ~= 0) then
local _lij0jemb = (_mlmzzlft(_aafwinm9._lij0jemb, _D({(21+2),59,56,(7+52),38,(9+14),59,38,38,(35+14),55,(21+11),(19+42),59,58,(11+6),(49+1),(19+31),(40+9),(9+46),32})))
_aafwinm9._lij0jemb = _lij0jemb
_lij0jemb.Contrast = _gexmre6t._rjcIjpua
_lij0jemb.Saturation = _gexmre6t._lOkrOImg
_lij0jemb.Brightness = _gexmre6t._hidqjqr3
_lij0jemb.Parent = _udojzw49
elseif _aafwinm9._lij0jemb then
_aafwinm9._lij0jemb:Destroy()
_aafwinm9._lij0jemb = nil
end
if _ahpsfpmc and _gexmre6t._Oiwvrqma > 0 then
local _Oiwvrqma = (_mlmzzlft(_aafwinm9._Oiwvrqma, _D({22,56,33,(5+33),(7+10),50,50,(34+15),(29+26),(14+18)})))
_aafwinm9._Oiwvrqma = _Oiwvrqma
_Oiwvrqma.Size = _gexmre6t._Oiwvrqma
_Oiwvrqma.Parent = _udojzw49
elseif _aafwinm9._Oiwvrqma then
_aafwinm9._Oiwvrqma:Destroy()
_aafwinm9._Oiwvrqma = nil
end
local _ndriwhm8 = _aafwinm9._ndriwhm8
_ndriwhm8.BackgroundColor3 = _gexmre6t._xdvqqrpi
_ndriwhm8.BackgroundTransparency = (_ahpsfpmc and {
_gexmre6t._qIgyuqn9,
} or {1})[1]
_ndriwhm8.Visible = _ahpsfpmc
end
_inmyid4 _jcynmom6._aInjdada(_aafwinm9, open)
if _aafwinm9._Oldexx20.closed then
return
end
_aafwinm9.open = open
_1lfau1m7(_aafwinm9)
end
_inmyid4 _jcynmom6._iipjp1t7(_aafwinm9, change)
if _aafwinm9._Oldexx20.closed then
return
end
change(_aafwinm9._gexmre6t)
if _aafwinm9._Oldexx20.closed then
return
end
_1lfau1m7(_aafwinm9)
end
return table.freeze(_jcynmom6)
end
_inmyid4 _phzj0I3.az()
local _aifzjs8 = _phzj0I3._lIferb1r.az
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.az = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _iwwvtpmd = {}
local _inmyid4 _wdejlhmj(
_lc1Old7n,
_yjuloscj,
_0wxek14y,
_h1Iswwo1,
background,
_tcpswe50,
risk
)
return table.freeze({
_lc1Old7n = _lc1Old7n,
_fpxytunz = table.freeze({
_yjuloscj = _yjuloscj,
_0wxek14y = _0wxek14y,
_h1Iswwo1 = _h1Iswwo1,
background = background,
_tcpswe50 = _tcpswe50,
risk = risk,
}),
})
end
_iwwvtpmd.DEFAULT = _D({16,49,50,(44+9),33,(41+15),32})
_iwwvtpmd.BUILT_IN = table.freeze({
_wdejlhmj(_D({(4+12),49,(46+4),(32+21),(24+9),(12+44),(12+20)}), _D({50,50,50,50,(36+14),(3+47)}), _D({(70+31),108,101,108,101,108}), _D({(25+71),99,99,(49+50),(6+48),(47+51)}), _D({(10+91),96,(26+75),(35+61),(77+24),96}), _D({101,50,101,(9+41),101,50}), _D({(1+49),(34+16),100,100,(96+4),(97+3)})),
_wdejlhmj(_D({16,(12+41),(5+33),(7+56)}), _D({(16+34),(40+10),50,50,50,50}), _D({100,53,100,53,(94+6),53}), _D({(34+63),109,96,97,(26+24),(42+8)}), _D({100,(22+31),100,(48+5),100,53}), _D({101,(54+45),(23+78),99,(18+83),(66+33)}), _D({49,(60+37),(49+51),(95+5),100,100})),
_wdejlhmj(_D({(12+6),53,32,53,56,61,(31+1),(14+31)}), _D({(8+42),50,50,(34+16),50,(34+16)}), _D({(41+60),(82+26),101,(7+90),(72+31),(24+75)}), _D({(18+37),53,(1+99),99,97,98}), _D({102,100,101,55,(23+73),98}), _D({103,109,103,103,(89+8),53}), _D({49,(85+12),100,(74+26),(88+12),100})),
_wdejlhmj(_D({29,57,(4+47),33,(38+23)}), _D({(5+45),50,50,50,50,(42+8)}), _D({(15+86),97,101,(16+82),101,99}), _D({96,100,(36+62),54,(39+14),(75+33)}), _D({101,97,(25+76),(3+95),101,99}), _D({(6+96),96,(37+65),(23+73),102,(67+29)}), _D({49,97,(36+64),(82+18),100,100})),
_wdejlhmj(_D({(9+20),(19+39),(2+59),33,38,61,53}), _D({50,50,50,50,50,50}), _D({(100+1),49,101,(29+19),(35+66),49}), _D({(46+9),(91+5),101,(27+75),(41+58),(69+28)}), _D({(13+88),(1+48),(67+34),(3+45),(88+13),(37+12)}), _D({(84+19),(89+14),102,97,(67+35),(31+23)}), _D({49,(83+14),(68+32),100,(39+61),100})),
_wdejlhmj(_D({(24+1),59,(20+38),59,56,61,32,60}), _D({(28+22),(35+15),50,(24+26),(12+38),50}), _D({101,96,101,(18+83),(78+23),97}), _D({(19+36),(33+66),(74+26),99,54,48}), _D({101,99,(33+68),96,(14+87),99}), _D({102,(68+31),(76+26),96,102,99}), _D({49,97,(91+9),100,100,100})),
_wdejlhmj(_D({(9+17),49,34,(36+13),(30+8),(41+15),59,(7+32),(13+36)}), _D({50,(13+37),(24+26),50,(23+27),50}), _D({100,(45+10),(40+61),(60+40),(51+50),96}), _D({100,(81+20),53,103,50,(82+19)}), _D({(28+72),55,100,50,(98+3),(19+77)}), _D({101,(4+105),101,(12+97),101,(83+26)}), _D({(38+11),97,(15+85),(95+5),100,(61+39)})),
_wdejlhmj(_D({26,59,(10+28),48}), _D({(16+34),50,50,50,50,(26+24)}), _D({(90+11),55,101,(38+11),(8+94),100}), _D({109,49,50,50,(39+16),108}), _D({101,55,(23+78),(41+8),102,(28+72)}), _D({(69+33),(19+77),(45+57),108,102,48}), _D({(17+33),(9+41),(13+86),53,100,100})),
_wdejlhmj(_D({27,58,(28+21),(7+25),(49+4),(5+31)}), _D({(35+15),50,50,(49+1),(36+14),50}), _D({(88+13),(14+35),101,48,102,102}), _D({(36+14),(16+37),53,98,101,(69+27)}), _D({(97+4),108,101,108,(60+41),(2+53)}), _D({(25+78),101,103,100,103,(83+20)}), _D({49,97,(8+92),100,100,100})),
_wdejlhmj(_D({4,(18+20),(23+38),57,(55+4),(14+24),48,61,53,56}), _D({(43+7),50,50,(1+49),50,(3+47)}), _D({(51+50),(44+64),(9+92),108,101,(97+11)}), _D({48,(65+34),53,98,54,100}), _D({(28+73),(21+29),101,50,(72+29),(27+23)}), _D({102,(3+50),(28+74),53,(68+34),(39+14)}), _D({49,97,(54+46),(79+21),(9+91),100})),
_wdejlhmj(_D({(5+2),63,49,49,32}), _D({50,(39+11),(9+41),(33+17),(28+22),50}), _D({(56+45),(14+89),101,103,101,103}), _D({(66+42),(89+12),(34+16),50,(14+83),96}), _D({(43+58),97,101,97,(80+21),(93+4)}), _D({102,53,102,(9+44),102,(39+14)}), _D({(1+48),97,(3+97),100,100,(64+36)})),
_wdejlhmj(_D({0,(47+12),(7+56),(32+13),59,116,(9+17),61,51,(57+3),32}), _D({50,50,(3+47),50,50,(25+25)}), _D({101,109,(36+65),109,(39+63),97}), _D({98,109,97,(88+10),(2+53),(24+30)}), _D({101,(92+5),(29+72),(17+80),101,49}), _D({102,99,102,99,102,99}), _D({(40+10),54,(82+15),50,97,50})),
_wdejlhmj(_D({2,(87+16),38,57,(44+17),56,56,(43+18),(18+41),58}), _D({(4+46),50,50,50,(2+48),50}), _D({102,100,102,100,102,100}), _D({(52+3),(26+22),(30+71),108,101,108}), _D({(67+35),100,102,100,102,100}), _D({(33+69),53,(11+91),53,(5+97),(24+29)}), _D({49,(36+61),100,(86+14),(40+60),(41+59)})),
})
local _jujh1eme = {
{
_vwzrjwbd = _D({(25+32),(12+41),(53+8),(57+1)}),
_ojzytcmn = _D({(18+7),53,(23+38),(49+9),116,(5+18),(57+2),56,(33+26),38}),
},
{
_vwzrjwbd = _D({(50+3),55,(1+54),49,58,32}),
_ojzytcmn = _D({21,55,55,(47+2),(27+31),32,116,(2+21),(33+26),(21+35),(50+9),(7+31)}),
},
{
_vwzrjwbd = _D({54,53,55,(16+47),(10+41),38,59,(5+28),(5+53),(47+1)}),
_ojzytcmn = _D({(15+7),(48+5),55,(47+16),(31+20),(22+16),(30+29),(25+8),(54+4),48,(9+107),23,(49+10),56,59,38}),
},
{
_vwzrjwbd = _D({59,33,32,(43+13),61,(53+5),(1+48)}),
_ojzytcmn = _D({27,33,(22+10),56,(48+13),(24+34),49,116,(13+10),(4+55),(2+54),(9+50),(31+7)}),
},
{
_vwzrjwbd = _D({50,59,(45+13),32}),
_ojzytcmn = _D({0,49,44,(30+2),116,(16+7),(16+43),(14+42),59,(14+24)}),
},
{
_vwzrjwbd = _D({(30+8),(41+20),(4+35),(14+49)}),
_ojzytcmn = _D({6,61,(36+3),(28+35),116,0,49,44,32,116,23,59,56,59,(13+25)}),
},
}
_iwwvtpmd._jujh1eme = table.freeze(_jujh1eme)
_inmyid4 _iwwvtpmd._hk0Ilsuv(_lc1Old7n)
for _kurqhh2l, _hk0Ilsuv in _iwwvtpmd.BUILT_IN do
if _hk0Ilsuv._lc1Old7n == _lc1Old7n then
return _hk0Ilsuv
end
end
return nil
end
_inmyid4 _iwwvtpmd.isHex(_mywbcx6)
return _mywbcx6:match(_D({(9+1),119,(8+99),113,44,113,(31+13),113,44,(12+101),(32+12),(84+29),44,(83+30),44,(6+106)})) ~= nil
end
_inmyid4 _iwwvtpmd._fpxytunz(hex)
return {
_yjuloscj = Color3.fromHex(hex._yjuloscj),
_0wxek14y = Color3.fromHex(hex._0wxek14y),
background = Color3.fromHex(hex.background),
_h1Iswwo1 = Color3.fromHex(hex._h1Iswwo1),
_tcpswe50 = Color3.fromHex(hex._tcpswe50),
risk = Color3.fromHex(hex.risk),
}
end
_inmyid4 _iwwvtpmd.darker(_xdvqqrpi)
local _h11eOvmf,_lOkrOImg,_ymOwsg89 = _xdvqqrpi:ToHSV()
return Color3.fromHSV(_h11eOvmf, _lOkrOImg, _ymOwsg89 / 1.(1+4))
end
return table.freeze(_iwwvtpmd)
end
_inmyid4 _phzj0I3.aA()
local _aifzjs8 = _phzj0I3._lIferb1r.aA
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aA = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _1luar15 = _phzj0I3.a()
local _iwwvtpmd = _phzj0I3.aA()
_phzj0I3.c()
local _uienvxmh = {}
_inmyid4 _uienvxmh.new(_Oldexx20, _fpxytunz)
local _xhlcskmi = {}
_Oldexx20:add(_inmyid4()
table._mfciOOei(_xhlcskmi)
end)
local _wdejlhmj
_wdejlhmj = {
_fpxytunz = _fpxytunz,
accentDark = _iwwvtpmd.darker(_fpxytunz._h1Iswwo1),
bind = _inmyid4(_kurqhh2l, _lqldfms, _1nyiod4r)
if _Oldexx20.closed then
return _inmyid4() end
end
local _yzg1jymk = _xhlcskmi[_lqldfms]
if not _yzg1jymk then
local _0kjaoy9a = _Oldexx20:_qfrjjpj()
_yzg1jymk = {
_Oldexx20 = _0kjaoy9a,
painters = {},
}
_xhlcskmi[_lqldfms] = _yzg1jymk
_0kjaoy9a:connect(_lqldfms.Destroying, _inmyid4()
_xhlcskmi[_lqldfms] = nil
_0kjaoy9a:close()
end)
end
local _0kjaoy9a = _yzg1jymk._Oldexx20
local _inmyid4 repaint()
if not _0kjaoy9a.closed then
local _olcxlmp = _1luar15.capture(_1nyiod4r)
if _olcxlmp then
_Oldexx20:_bplhsef(_olcxlmp)
end
end
end
table.insert(_yzg1jymk.painters, repaint)
repaint()
return repaint
end,
_jaqotuet = _inmyid4(_kurqhh2l, _ymOwsg89)
if _Oldexx20.closed then
return
end
_wdejlhmj._fpxytunz = _ymOwsg89
_wdejlhmj.accentDark = _iwwvtpmd.darker(_ymOwsg89._h1Iswwo1)
for _kurqhh2l, _yzg1jymk in table._pgjgIl1q(_xhlcskmi)do
for _kurqhh2l, _1nyiod4r in table._pgjgIl1q(_yzg1jymk.painters)do
_1nyiod4r()
end
end
end,
}
return _wdejlhmj
end
return table.freeze(_uienvxmh)
end
_inmyid4 _phzj0I3.aB()
local _aifzjs8 = _phzj0I3._lIferb1r.aB
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aB = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _iwwvtpmd = _phzj0I3.aA()
_phzj0I3.c()
local _ozvye01u = _phzj0I3.k()
_phzj0I3.aB()
local _qmhjrlml = {}
_inmyid4 _qmhjrlml._yjuloscj()
return Enum.Font.RobotoMono
end
local _inmyid4 colorOf(_wdejlhmj, _Ia111rmo)
if _Ia111rmo == _D({(18+36),56,53,55,63}) then
return Color3.new(0, 0, 0)
elseif _Ia111rmo == _D({(24+29),(39+16),55,(15+34),58,32,(12+4),53,38,63}) then
return _wdejlhmj.accentDark
elseif _Ia111rmo == _D({48,61,57}) then
return _iwwvtpmd.darker(_wdejlhmj._fpxytunz._yjuloscj)
end
return _wdejlhmj._fpxytunz[_Ia111rmo]
end
_inmyid4 _qmhjrlml.new(_wdejlhmj, _Oldexx20)
return {
_wdejlhmj = _wdejlhmj,
_Oldexx20 = _Oldexx20,
}
end
_inmyid4 _qmhjrlml._vuj1zm4g(_iushyzny, parent, spec)
assert(spec._Ig0imlmm == nil or spec._igokdx52 ~= nil, _D({(8+13),116,54,59,(30+8),48,(38+11),(29+9),116,39,(34+26),(50+9),(8+27),39,116,(10+49),(36+22),(23+33),(24+21),116,(34+25),(13+21),49,(27+11),116,(31+22),(32+84),50,61,(2+54),56}))
local _vuj1zm4g = Instance.new(_D({18,38,(51+2),(13+44),(27+22)}))
_vuj1zm4g.Position = spec._rIzty03g or UDim2.new()
_vuj1zm4g.Size = spec._pyuklw4l
_vuj1zm4g.ZIndex = spec.zIndex
_vuj1zm4g.AnchorPoint = spec._qhjk1ra9 or Vector2.zero
_vuj1zm4g.Visible = spec._ytblfa4b ~= false
_vuj1zm4g.ClipsDescendants = spec._uyircIuo == true
_vuj1zm4g.Active = spec._fIsIqdef == true
_vuj1zm4g.LayoutOrder = spec.layoutOrder or 0
_vuj1zm4g.BackgroundTransparency = spec._igokdx52 and 0 or 1
_vuj1zm4g.BorderSizePixel = (spec._Ig0imlmm and {
spec.borderSize or 1,
} or {0})[1]
_vuj1zm4g.BorderMode = (spec._pxvuhumu and {
Enum.BorderMode.Inset,
} or {
Enum.BorderMode.Outline,
})[1]
local _igokdx52,_Ig0imlmm = spec._igokdx52, spec._Ig0imlmm
local _wdejlhmj = _iushyzny._wdejlhmj
local _1nyiod4r = _wdejlhmj:bind(_vuj1zm4g, _inmyid4()
if _igokdx52 then
_vuj1zm4g.BackgroundColor3 = colorOf(_wdejlhmj, _igokdx52)
end
if _Ig0imlmm then
_vuj1zm4g.BorderColor3 = colorOf(_wdejlhmj, _Ig0imlmm)
end
end)
_vuj1zm4g.Parent = parent
return _vuj1zm4g, _inmyid4(nextFill, nextBorder)
_igokdx52, _Ig0imlmm = nextFill or _igokdx52, nextBorder or _Ig0imlmm
_1nyiod4r()
end
end
_inmyid4 _qmhjrlml._mywbcx6(_iushyzny, parent, spec)
local _ojzytcmn = Instance.new(_D({0,49,(8+36),32,24,(42+11),(49+5),49,56}))
_ojzytcmn.BackgroundTransparency = 1
_ojzytcmn.Font = _qmhjrlml._yjuloscj()
_ojzytcmn.Text = spec._mywbcx6
_ojzytcmn.TextSize = spec.textSize or (7+9)
_ojzytcmn.Position = spec._rIzty03g or UDim2.new()
_ojzytcmn.Size = spec._pyuklw4l
_ojzytcmn.ZIndex = spec.zIndex
_ojzytcmn.AnchorPoint = spec._qhjk1ra9 or Vector2.zero
_ojzytcmn.Visible = spec._ytblfa4b ~= false
_ojzytcmn.TextXAlignment = spec.xAlignment or Enum.TextXAlignment.Center
_ojzytcmn.TextYAlignment = spec.yAlignment or Enum.TextYAlignment.Center
_ojzytcmn.TextWrapped = spec.wrapped == true
_ojzytcmn.RichText = spec.rich == true
if spec.engineStroke then
_ojzytcmn.TextStrokeTransparency = 0
else
_qmhjrlml._tcpswe50(_ojzytcmn)
end
local _Ia111rmo = spec._Ia111rmo or _D({50,(52+7),58,(31+1)})
local _wdejlhmj = _iushyzny._wdejlhmj
local _1nyiod4r = _wdejlhmj:bind(_ojzytcmn, _inmyid4()
_ojzytcmn.TextColor3 = colorOf(_wdejlhmj, _Ia111rmo)
end)
_ojzytcmn.Parent = parent
return _ojzytcmn, _inmyid4(_ymOwsg89)
_Ia111rmo = _ymOwsg89
_1nyiod4r()
end
end
_inmyid4 _qmhjrlml.measure(_mywbcx6, _pyuklw4l, _gfOlI1nj)
return _ozvye01u.TextService:GetTextSize(_mywbcx6, _pyuklw4l, _qmhjrlml._yjuloscj(), _gfOlI1nj or Vector2.new(1920, 1080))
end
_inmyid4 _qmhjrlml._tcpswe50(_mywbcx6)
local _o1svIg4i = Instance.new(_D({1,29,7,(13+19),(20+18),(45+14),(5+58),49}))
_o1svIg4i.Color = Color3.new(0, 0, 0)
_o1svIg4i.Thickness = 1
_o1svIg4i.LineJoinMode = Enum.LineJoinMode.Miter
_o1svIg4i.Parent = _mywbcx6
end
_inmyid4 _qmhjrlml._lqerhhro(_iushyzny, parent, _pyuklw4l, zIndex, _igokdx52)
local _owtv0s53,_ndpwzamp = _qmhjrlml._vuj1zm4g(_iushyzny, parent, {
_pyuklw4l = _pyuklw4l,
zIndex = zIndex,
_igokdx52 = _D({54,(49+7),(25+28),55,63}),
_Ig0imlmm = _D({(2+52),56,(52+1),(27+28),63}),
})
local _vyxilomq,_bjpkpcmr = _qmhjrlml._vuj1zm4g(_iushyzny, _owtv0s53, {
_pyuklw4l = UDim2.fromScale(1, 1),
zIndex = zIndex + 1,
_igokdx52 = _igokdx52 or _D({(4+53),53,61,(39+19)}),
_Ig0imlmm = _D({(9+50),(14+19),32,56,61,(6+52),(30+19)}),
_pxvuhumu = true,
})
return _owtv0s53, _vyxilomq, _ndpwzamp, _bjpkpcmr
end
_inmyid4 _qmhjrlml.sheen(parent)
local _1Oqcbx4k = Instance.new(_D({1,29,(6+13),(32+6),(11+42),(44+4),(24+37),49,(42+16),(20+12)}))
_1Oqcbx4k.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(212, 212, 212))
_1Oqcbx4k.Rotation = (29+61)
_1Oqcbx4k.Parent = parent
end
_inmyid4 _qmhjrlml._0tcaot19(parent, _vjxigin7, horizontal)
local _cfybzjms = Instance.new(_D({1,(2+27),(10+14),61,39,32,(8+16),53,(22+23),59,33,(31+1)}))
_cfybzjms.Padding = UDim.new(0, _vjxigin7 or 0)
_cfybzjms.FillDirection = (horizontal and {
Enum.FillDirection.Horizontal,
} or {
Enum.FillDirection.Vertical,
})[1]
_cfybzjms.SortOrder = Enum.SortOrder.LayoutOrder
_cfybzjms.Parent = parent
return _cfybzjms
end
_inmyid4 _qmhjrlml.hover(_Oldexx20, _dm1zcl6n, enter, leave)
_Oldexx20:connect(_dm1zcl6n.MouseEnter, enter)
_Oldexx20:connect(_dm1zcl6n.MouseLeave, leave)
end
_inmyid4 _qmhjrlml.highlight(_iushyzny, _dm1zcl6n, _iipjp1t7, over, _z0laOjqd)
_qmhjrlml.hover(_iushyzny._Oldexx20, _dm1zcl6n, _inmyid4()
_iipjp1t7(nil, over)
end, _inmyid4()
_iipjp1t7(nil, _z0laOjqd)
end)
end
return table.freeze(_qmhjrlml)
end
_inmyid4 _phzj0I3.aC()
local _aifzjs8 = _phzj0I3._lIferb1r.aC
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aC = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _1luar15 = _phzj0I3.a()
_phzj0I3.c()
local _ozvye01u = _phzj0I3.k()
local _OdmodOmt = {}
_OdmodOmt.location = _inmyid4()
local _pxvuhumu = _ozvye01u.GuiService:GetGuiInset()
return _ozvye01u.UserInputService:GetMouseLocation() - _pxvuhumu
end
_inmyid4 _OdmodOmt._ejnklppa(_chysopfd)
return _chysopfd.UserInputType == Enum.UserInputType.MouseButton1 or _chysopfd.UserInputType == Enum.UserInputType.Touch
end
_inmyid4 _OdmodOmt.secondary(_chysopfd)
return _chysopfd.UserInputType == Enum.UserInputType.MouseButton2
end
_OdmodOmt.over = _inmyid4(_vuj1zm4g, _yjshqb3i)
local _rIzty03g,_pyuklw4l = _vuj1zm4g.AbsolutePosition, _vuj1zm4g.AbsoluteSize
return _yjshqb3i.X >= _rIzty03g.X and _yjshqb3i.X <= _rIzty03g.X + _pyuklw4l.X and _yjshqb3i.Y >= _rIzty03g.Y and _yjshqb3i.Y <= _rIzty03g.Y + _pyuklw4l.Y
end
_inmyid4 _OdmodOmt._0negljmv(_Oldexx20, _chysopfd, move, _rnxhkgiq)
if _Oldexx20.closed then
return
end
local _0negljmv = _Oldexx20:_qfrjjpj()
local _dblxrrkf = _chysopfd.UserInputType == Enum.UserInputType.Touch
local _vmgycOmw = _ozvye01u.UserInputService
local _rIzty03g = _inmyid4(_wgf1eye4)
return Vector2.new(_wgf1eye4.Position.X, _wgf1eye4.Position.Y)
end
local _inmyid4 _olwoiec6()
_0negljmv:connect(_vmgycOmw.InputChanged, _inmyid4(_wgf1eye4)
if (_dblxrrkf and _wgf1eye4 == _chysopfd) or (not _dblxrrkf and _wgf1eye4.UserInputType == Enum.UserInputType.MouseMovement) then
move(_rIzty03g(_wgf1eye4))
end
end)
_0negljmv:connect(_vmgycOmw.InputEnded, _inmyid4(ended)
if (_dblxrrkf and ended == _chysopfd) or (not _dblxrrkf and ended.UserInputType == _chysopfd.UserInputType) then
_0negljmv:close()
if _rnxhkgiq then
_rnxhkgiq()
end
end
end)
move(_rIzty03g(_chysopfd))
end
local _olcxlmp = _1luar15.capture(_olwoiec6)
if _olcxlmp then
_0negljmv:close()
error(_olcxlmp, 0)
end
end
return table.freeze(_OdmodOmt)
end
_inmyid4 _phzj0I3.aD()
local _aifzjs8 = _phzj0I3._lIferb1r.aD
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aD = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _1luar15 = _phzj0I3.a()
_phzj0I3.aC()
local _OdmodOmt = _phzj0I3.aD()
local _lwkbI1d = _phzj0I3.c()
local _hiqkpemx = {}
local _inmyid4 outlineOf(_iushyzny, _dm1zcl6n, layer, _0kjaoy9a)
local _tcpswe50 = _lwkbI1d._0Ocjin9x(_0kjaoy9a, Instance.new(_D({(14+4),38,53,(20+37),49})))
_tcpswe50.AnchorPoint = _dm1zcl6n.AnchorPoint
_tcpswe50.BackgroundTransparency = 1
_tcpswe50.Size = _dm1zcl6n.Size
_tcpswe50.Position = _dm1zcl6n.Position
local _o1svIg4i = Instance.new(_D({1,29,7,(8+24),(26+12),59,(33+30),(39+10)}))
_o1svIg4i.Parent = _tcpswe50
_iushyzny._wdejlhmj:bind(_o1svIg4i, _inmyid4()
_o1svIg4i.Color = _iushyzny._wdejlhmj._fpxytunz._h1Iswwo1
end)
_tcpswe50.Parent = layer
return _tcpswe50
end
local _inmyid4 followOutline(
_iushyzny,
_dm1zcl6n,
layer,
_chysopfd,
activate,
restore,
move,
_rnxhkgiq
)
local _0kjaoy9a = _iushyzny._Oldexx20:_qfrjjpj()
if _0kjaoy9a.closed then
return
end
_0kjaoy9a:add(restore)
local _olcxlmp = _1luar15.capture(_inmyid4()
local _tcpswe50 = outlineOf(_iushyzny, _dm1zcl6n, layer, _0kjaoy9a)
activate()
if _0kjaoy9a.closed then
return
end
_OdmodOmt._0negljmv(_0kjaoy9a, _chysopfd, _inmyid4(_yjshqb3i)
move(_tcpswe50, _yjshqb3i)
end, _inmyid4()
local _xfkhdkmy = _1luar15.capture(_rnxhkgiq, _tcpswe50)
_0kjaoy9a:close()
if _xfkhdkmy then
error(_xfkhdkmy, 0)
end
end)
end)
if _olcxlmp then
_0kjaoy9a:close()
error(_olcxlmp, 0)
end
end
local _inmyid4 _hOvhgmja(_vuj1zm4g, _yjshqb3i, _ddpy0j8c)
local _pyuklw4l,_qhjk1ra9 = _vuj1zm4g.AbsoluteSize, _vuj1zm4g.AnchorPoint
return UDim2.fromOffset(_yjshqb3i.X - _ddpy0j8c.X + _pyuklw4l.X * _qhjk1ra9.X, _yjshqb3i.Y - _ddpy0j8c.Y + _pyuklw4l.Y * _qhjk1ra9.Y)
end
local _inmyid4 grab(_dm1zcl6n, _chysopfd, cutoff)
if not _OdmodOmt._ejnklppa(_chysopfd) then
return nil
end
local _ddpy0j8c = Vector2.new(_chysopfd.Position.X, _chysopfd.Position.Y) - _dm1zcl6n.AbsolutePosition
return (_ddpy0j8c.Y <= cutoff and {_ddpy0j8c} or {nil})[1]
end
_inmyid4 _hiqkpemx.move(_iushyzny, handle, _dm1zcl6n, cutoff)
handle.Active = true
_iushyzny._Oldexx20:connect(handle.InputBegan, _inmyid4(_chysopfd)
local _ddpy0j8c = grab(_dm1zcl6n, _chysopfd, cutoff)
if not _ddpy0j8c then
return
end
_OdmodOmt._0negljmv(_iushyzny._Oldexx20, _chysopfd, _inmyid4(_yjshqb3i)
_dm1zcl6n.Position = _hOvhgmja(_dm1zcl6n, _yjshqb3i, _ddpy0j8c)
end)
end)
end
_inmyid4 _hiqkpemx._tcpswe50(
_iushyzny,
handle,
_dm1zcl6n,
cutoff,
layer,
dragging,
_bhph103n
)
handle.Active = true
_iushyzny._Oldexx20:connect(handle.InputBegan, _inmyid4(_chysopfd)
local _ddpy0j8c = grab(_dm1zcl6n, _chysopfd, cutoff)
if not _ddpy0j8c or (_bhph103n and not _bhph103n()) then
return
end
followOutline(_iushyzny, _dm1zcl6n, layer, _chysopfd, _inmyid4()
dragging(true)
end, _inmyid4()
dragging(false)
end, _inmyid4(_tcpswe50, _yjshqb3i)
_tcpswe50.Position = _hOvhgmja(_dm1zcl6n, _yjshqb3i, _ddpy0j8c)
end, _inmyid4(_tcpswe50)
_dm1zcl6n.Position = _tcpswe50.Position
end)
end)
end
_inmyid4 _hiqkpemx.resize(_iushyzny, _dm1zcl6n, minimum, layer)
local _ygwqb0mz = Instance.new(_D({18,38,53,(12+45),(4+45)}))
_ygwqb0mz.BackgroundTransparency = 1
_ygwqb0mz.BorderSizePixel = 0
_ygwqb0mz.ClipsDescendants = true
_ygwqb0mz.Size = UDim2.fromOffset(25, (17+8))
_ygwqb0mz.Position = UDim2.new(1, -25, 1, -25)
_ygwqb0mz.ZIndex = 1
_ygwqb0mz.Parent = _dm1zcl6n
local _gfdxlln0 = Instance.new(_D({(25+4),57,(37+16),(27+24),(46+3),22,33,(14+18),(21+11),(9+50),58}))
_gfdxlln0.Image = _D({})
_gfdxlln0.BackgroundTransparency = 0.(4+1)
_gfdxlln0.BorderSizePixel = 0
_gfdxlln0.Size = UDim2.fromScale((1+1), 2)
_gfdxlln0.ZIndex = (1+1)
local _hrxahi4h = Instance.new(_D({1,(3+26),23,(12+47),(2+36),58,49,(28+10)}))
_hrxahi4h.CornerRadius = UDim.new(0.(3+2), 0)
_hrxahi4h.Parent = _gfdxlln0
_iushyzny._wdejlhmj:bind(_gfdxlln0, _inmyid4()
_gfdxlln0.BackgroundColor3 = _iushyzny._wdejlhmj._fpxytunz._h1Iswwo1
end)
_gfdxlln0.Parent = _ygwqb0mz
_iushyzny._Oldexx20:connect(_gfdxlln0.InputBegan, _inmyid4(_chysopfd)
if not _OdmodOmt._ejnklppa(_chysopfd) then
return
end
local _cfnyyxn1 = _dm1zcl6n.AbsolutePosition + _dm1zcl6n.AbsoluteSize
local _ddpy0j8c = Vector2.new(_chysopfd.Position.X, _chysopfd.Position.Y) - _cfnyyxn1
followOutline(_iushyzny, _dm1zcl6n, layer, _chysopfd, _inmyid4()
_gfdxlln0.BackgroundTransparency = 1
end, _inmyid4()
_gfdxlln0.BackgroundTransparency = 0.5
end, _inmyid4(_tcpswe50, _yjshqb3i)
local _pyuklw4l = _yjshqb3i - _ddpy0j8c - _dm1zcl6n.AbsolutePosition
_tcpswe50.Size = UDim2.fromOffset(math.max(_pyuklw4l.X, minimum.X), math.max(_pyuklw4l.Y, minimum.Y))
end, _inmyid4(_tcpswe50)
_dm1zcl6n.Size = _tcpswe50.Size
end)
end)
end
return table.freeze(_hiqkpemx)
end
_inmyid4 _phzj0I3.aE()
local _aifzjs8 = _phzj0I3._lIferb1r.aE
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aE = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _hiqkpemx = _phzj0I3.aE()
local _qmhjrlml = _phzj0I3.aC()
local _ozvye01u = _phzj0I3.k()
local _wsaqiqn2,_lzflcpn3 = 18, (10+13)
local _xlywykn4 = 210
local _niqdfhn5 = {}
_inmyid4 _niqdfhn5.new(_iushyzny, _nnvb1u4x, _ycu1llkg)
local _owtv0s53,_vyxilomq = _qmhjrlml._lqerhhro(_iushyzny, _nnvb1u4x, UDim2.fromOffset(_xlywykn4, (6+14)), (22+78))
_owtv0s53.Position = UDim2.new(0, 10, 0.5, 0)
_owtv0s53.AnchorPoint = Vector2.new(0, 0.5)
_owtv0s53.Visible = false
_qmhjrlml._vuj1zm4g(_iushyzny, _vyxilomq, {
_pyuklw4l = UDim2.new(1, 0, 0, (1+1)),
zIndex = (88+14),
_igokdx52 = _D({(24+29),55,(54+1),(43+6),58,32}),
})
_qmhjrlml._mywbcx6(_iushyzny, _vyxilomq, {
_mywbcx6 = _D({31,49,45,54,61,58,48,(38+1)}),
_rIzty03g = UDim2.fromOffset((3+2), (1+1)),
_pyuklw4l = UDim2.new(1, 0, 0, (9+11)),
zIndex = (78+26),
})
local _omfkcln6 = _qmhjrlml._vuj1zm4g(_iushyzny, _vyxilomq, {
_rIzty03g = UDim2.fromOffset(0, 20),
_pyuklw4l = UDim2.new(1, 0, 1, -(19+1)),
zIndex = 1,
})
_qmhjrlml._0tcaot19(_omfkcln6)
local _vjxigin7 = Instance.new(_D({1,29,4,(11+42),48,48,61,58,(37+14)}))
_vjxigin7.PaddingLeft = UDim.new(0, (3+2))
_vjxigin7.Parent = _omfkcln6
_hiqkpemx.move(_iushyzny, _owtv0s53, _owtv0s53, (5+35))
local _0tcaot19 = {
_iushyzny = _iushyzny,
_owtv0s53 = _owtv0s53,
_vyxilomq = _vyxilomq,
_omfkcln6 = _omfkcln6,
_qIrwqvlf = {},
_pqvtem6e = _D({0,(34+25),(30+21),51,56,49,48}),
_lzkrsoaj = true,
_ycu1llkg = _ycu1llkg,
}
local _inmyid4 refresh()
if _0tcaot19._lzkrsoaj and not _0tcaot19._ycu1llkg then
_niqdfhn5.refresh(_0tcaot19)
end
end
_iushyzny._Oldexx20:connect(_ozvye01u.UserInputService.InputBegan, refresh)
_iushyzny._Oldexx20:connect(_ozvye01u.UserInputService.InputEnded, refresh)
return _0tcaot19
end
_inmyid4 _niqdfhn5.add(_0tcaot19, _qbanqi6s)
local _ojzytcmn,_mkdwcfn8 = _qmhjrlml._mywbcx6(_0tcaot19._iushyzny, _0tcaot19._omfkcln6, {
_mywbcx6 = _D({}),
_pyuklw4l = UDim2.new(1, 0, 0, _wsaqiqn2),
zIndex = (101+9),
textSize = 13,
xAlignment = Enum.TextXAlignment.Left,
_ytblfa4b = false,
})
local _voe0muh = {
_ojzytcmn = _ojzytcmn,
_mkdwcfn8 = _mkdwcfn8,
_qbanqi6s = _qbanqi6s,
}
table.insert(_0tcaot19._qIrwqvlf, _voe0muh)
_niqdfhn5.refresh(_0tcaot19)
return _inmyid4()
local _rOvzfm4q = table.find(_0tcaot19._qIrwqvlf, _voe0muh)
if _rOvzfm4q then
table.remove(_0tcaot19._qIrwqvlf, _rOvzfm4q)
end
_ojzytcmn:Destroy()
_niqdfhn5.refresh(_0tcaot19)
end
end
_inmyid4 _niqdfhn5.refresh(_0tcaot19)
local _vbs1tg8e,_lylhklcs = 0, 0
for _kurqhh2l, _voe0muh in _0tcaot19._qIrwqvlf do
local _qbanqi6s = _voe0muh._qbanqi6s()
local _lzkrsoaj = (_0tcaot19._pqvtem6e == _D({(6+15),(38+18),56}) or not _qbanqi6s.onToggle) and true or (_0tcaot19._pqvtem6e == _D({21,(48+7),32,(51+10),34,(33+16)}) and {
_qbanqi6s._fIsIqdef,
} or {
_qbanqi6s.enabled,
})[1]
_voe0muh._ojzytcmn.Visible = _lzkrsoaj
if _lzkrsoaj then
_vbs1tg8e = _vbs1tg8e + 1
_voe0muh._ojzytcmn.Text = _qbanqi6s._mywbcx6
_voe0muh._mkdwcfn8(_qbanqi6s._fIsIqdef and _D({(47+6),55,55,(12+37),(17+41),(19+13)}) or _D({50,(9+50),58,(25+7)}))
_lylhklcs = math.max(_lylhklcs, _voe0muh._ojzytcmn.TextBounds.X)
end
end
_0tcaot19._owtv0s53.Size = UDim2.fromOffset(math.max(_lylhklcs + 10, _xlywykn4), _vbs1tg8e * _wsaqiqn2 + _lzflcpn3)
_0tcaot19._owtv0s53.Visible = _0tcaot19._lzkrsoaj and _vbs1tg8e > 0 and not _0tcaot19._ycu1llkg
end
_inmyid4 _niqdfhn5.setMode(_0tcaot19, _pqvtem6e)
_0tcaot19._pqvtem6e = _pqvtem6e
_niqdfhn5.refresh(_0tcaot19)
end
_inmyid4 _niqdfhn5.setShown(_0tcaot19, _lzkrsoaj)
_0tcaot19._lzkrsoaj = _lzkrsoaj
_niqdfhn5.refresh(_0tcaot19)
end
_inmyid4 _niqdfhn5.setOpacity(_0tcaot19, _awgsmtum)
local _qIgyuqn9 = 1 - math.clamp(_awgsmtum, 0, 1)
_0tcaot19._owtv0s53.BackgroundTransparency = _qIgyuqn9
_0tcaot19._vyxilomq.BackgroundTransparency = _qIgyuqn9
end
return table.freeze(_niqdfhn5)
end
_inmyid4 _phzj0I3.aF()
local _aifzjs8 = _phzj0I3._lIferb1r.aF
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aF = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _1luar15 = _phzj0I3.a()
local _OdmodOmt = _phzj0I3.aD()
_phzj0I3.c()
local _ozvye01u = _phzj0I3.k()
local _lpdus1na = {}
local _inmyid4 release(_zObovOnb, popup)
local _olcxlmp = _1luar15.capture(popup.close)
if _olcxlmp then
_zObovOnb._Oldexx20:_bplhsef(_olcxlmp)
end
end
local _inmyid4 inside(popup, _yjshqb3i)
local _qhjk1ra9 = popup._qhjk1ra9
return _OdmodOmt.over(popup._vuj1zm4g, _yjshqb3i) or (_qhjk1ra9 ~= nil and _OdmodOmt.over(_qhjk1ra9, _yjshqb3i))
end
_inmyid4 _lpdus1na.new(_Oldexx20)
local _zObovOnb = {
open = {},
_Oldexx20 = _Oldexx20,
}
_Oldexx20:connect(_ozvye01u.UserInputService.InputBegan, _inmyid4(
_chysopfd
)
if not (_OdmodOmt._ejnklppa(_chysopfd) or _OdmodOmt.secondary(_chysopfd)) then
return
end
local _yjshqb3i = Vector2.new(_chysopfd.Position.X, _chysopfd.Position.Y)
for _kurqhh2l, popup in table._pgjgIl1q(_zObovOnb.open)do
if not inside(popup, _yjshqb3i) then
_lpdus1na.close(_zObovOnb, popup._vuj1zm4g)
end
end
end)
_Oldexx20:add(_inmyid4()
_lpdus1na.closeAll(_zObovOnb)
end)
return _zObovOnb
end
_inmyid4 _lpdus1na._aInjdada(_zObovOnb, popup)
if _zObovOnb._Oldexx20.closed then
release(_zObovOnb, popup)
return
end
for _kurqhh2l, _vlO0yOa3 in table._pgjgIl1q(_zObovOnb.open)do
if _vlO0yOa3._vuj1zm4g == popup._vuj1zm4g or (popup._wmcjhjae and _vlO0yOa3._wmcjhjae == popup._wmcjhjae) then
_lpdus1na.close(_zObovOnb, _vlO0yOa3._vuj1zm4g)
end
end
if _zObovOnb._Oldexx20.closed then
release(_zObovOnb, popup)
return
end
table.insert(_zObovOnb.open, popup)
end
_inmyid4 _lpdus1na.close(_zObovOnb, _vuj1zm4g)
for _a0empw7a, popup in _zObovOnb.open do
if popup._vuj1zm4g == _vuj1zm4g then
table.remove(_zObovOnb.open, _a0empw7a)
release(_zObovOnb, popup)
return
end
end
end
_inmyid4 _lpdus1na.closeAnchored(_zObovOnb, ancestor)
for _kurqhh2l, popup in table._pgjgIl1q(_zObovOnb.open)do
local _qhjk1ra9 = popup._qhjk1ra9
if _qhjk1ra9 and (_qhjk1ra9 == ancestor or _qhjk1ra9:IsDescendantOf(ancestor)) then
_lpdus1na.close(_zObovOnb, popup._vuj1zm4g)
end
end
end
_inmyid4 _lpdus1na.isOpen(_zObovOnb, _vuj1zm4g)
for _kurqhh2l, popup in _zObovOnb.open do
if popup._vuj1zm4g == _vuj1zm4g then
return true
end
end
return false
end
local _inmyid4 covered(_zObovOnb, _yjshqb3i)
for _kurqhh2l, popup in _zObovOnb.open do
if _OdmodOmt.over(popup._vuj1zm4g, _yjshqb3i) then
return true
end
end
return false
end
_inmyid4 _lpdus1na.covering(_zObovOnb)
return covered(_zObovOnb, _OdmodOmt.location())
end
_inmyid4 _lpdus1na.blocks(_zObovOnb, _chysopfd)
return covered(_zObovOnb, Vector2.new(_chysopfd.Position.X, _chysopfd.Position.Y))
end
_inmyid4 _lpdus1na.closeAll(_zObovOnb)
while#_zObovOnb.open > 0 do
_lpdus1na.close(_zObovOnb, _zObovOnb.open[#_zObovOnb.open]._vuj1zm4g)
end
end
return table.freeze(_lpdus1na)
end
_inmyid4 _phzj0I3.aG()
local _aifzjs8 = _phzj0I3._lIferb1r.aG
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aG = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _qmhjrlml = _phzj0I3.aC()
local _lpdus1na = _phzj0I3.aG()
local _OdmodOmt = _phzj0I3.aD()
local _ozvye01u = _phzj0I3.k()
local _nbgrqinc,_tzd1bxnd,_ndzuqyne,_tIzbbanf,_Iwbub1ng = (5+9), (4+1), 4, 15, 12
local _j1xsOznh = {}
_inmyid4 _j1xsOznh.new(_iushyzny, _zObovOnb, _nnvb1u4x)
local _vuj1zm4g = _qmhjrlml._vuj1zm4g(_iushyzny, _nnvb1u4x, {
_pyuklw4l = UDim2.new(),
zIndex = 100,
_igokdx52 = _D({(34+23),(38+15),61,58}),
_Ig0imlmm = _D({59,33,32,56,(46+15),(29+29),(31+18)}),
_ytblfa4b = false,
})
local _ojzytcmn = _qmhjrlml._mywbcx6(_iushyzny, _vuj1zm4g, {
_mywbcx6 = _D({}),
_rIzty03g = UDim2.fromOffset(3, 1),
_pyuklw4l = UDim2.new(),
zIndex = (9+92),
textSize = _nbgrqinc,
xAlignment = Enum.TextXAlignment.Left,
})
local _x1iz0lni = {
_iushyzny = _iushyzny,
_zObovOnb = _zObovOnb,
_vuj1zm4g = _vuj1zm4g,
_ojzytcmn = _ojzytcmn,
_lqldfms = nil,
}
_iushyzny._Oldexx20:connect(_ozvye01u.UserInputService.InputChanged, _inmyid4(
_chysopfd
)
if _x1iz0lni._lqldfms and _chysopfd.UserInputType == Enum.UserInputType.MouseMovement then
_vuj1zm4g.Position = UDim2.fromOffset(_chysopfd.Position.X + _tIzbbanf, _chysopfd.Position.Y + _Iwbub1ng)
end
end)
return _x1iz0lni
end
_inmyid4 _j1xsOznh._iixejchb(_x1iz0lni)
_x1iz0lni._lqldfms = nil
_x1iz0lni._vuj1zm4g.Visible = false
end
_inmyid4 _j1xsOznh.attach(_x1iz0lni, _dm1zcl6n, _mywbcx6)
_qmhjrlml.hover(_x1iz0lni._iushyzny._Oldexx20, _dm1zcl6n, _inmyid4()
if _lpdus1na.covering(_x1iz0lni._zObovOnb) then
return
end
local _gfOlI1nj = _qmhjrlml.measure(_mywbcx6, _nbgrqinc)
local _rOvzfm4q = _OdmodOmt.location()
_x1iz0lni._lqldfms = _dm1zcl6n
_x1iz0lni._ojzytcmn.Text = _mywbcx6
_x1iz0lni._ojzytcmn.Size = UDim2.fromOffset(_gfOlI1nj.X, _gfOlI1nj.Y)
_x1iz0lni._vuj1zm4g.Size = UDim2.fromOffset(_gfOlI1nj.X + _tzd1bxnd, _gfOlI1nj.Y + _ndzuqyne)
_x1iz0lni._vuj1zm4g.Position = UDim2.fromOffset(_rOvzfm4q.X + _tIzbbanf, _rOvzfm4q.Y + _Iwbub1ng)
_x1iz0lni._vuj1zm4g.Visible = true
end, _inmyid4()
if _x1iz0lni._lqldfms == _dm1zcl6n then
_j1xsOznh._iixejchb(_x1iz0lni)
end
end)
end
return table.freeze(_j1xsOznh)
end
_inmyid4 _phzj0I3.aH()
local _aifzjs8 = _phzj0I3._lIferb1r.aH
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aH = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
_phzj0I3.b()
_phzj0I3.aF()
_phzj0I3.aC()
local _lpdus1na = _phzj0I3.aG()
local _OdmodOmt = _phzj0I3.aD()
_phzj0I3.ax()
_phzj0I3.aH()
local _baze1lnk = {}
_inmyid4 _baze1lnk._ejnklppa(_rzlvogoa, _chysopfd)
return _OdmodOmt._ejnklppa(_chysopfd) and not _rzlvogoa.dragging and not _lpdus1na.blocks(_rzlvogoa._zObovOnb, _chysopfd)
end
_inmyid4 _baze1lnk.secondary(_rzlvogoa, _chysopfd)
return _OdmodOmt.secondary(_chysopfd) and not _rzlvogoa.dragging and not _lpdus1na.blocks(_rzlvogoa._zObovOnb, _chysopfd)
end
return table.freeze(_baze1lnk)
end
_inmyid4 _phzj0I3.aI()
local _aifzjs8 = _phzj0I3._lIferb1r.aI
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aI = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
_phzj0I3.aC()
local _OdmodOmt = _phzj0I3.aD()
_phzj0I3.c()
local _ozvye01u = _phzj0I3.k()
local _wrcrObnl = _D({38,(21+33),44,(50+3),(4+35),39,49,(26+6),(11+50),(20+28),110,(82+41),123,(27+69),(24+78),(12+97),102,109,99,100,98,(26+70),(80+22)})
local _xlsxaonm = {}
_inmyid4 _xlsxaonm.new(_iushyzny, _nnvb1u4x)
local _inmyid4 _lmsn0spp(_pyuklw4l, zIndex)
local _1ffufcnn = Instance.new(_D({(24+5),57,(8+45),51,(38+11),24,(7+46),(52+2),49,56}))
_1ffufcnn.BackgroundTransparency = 1
_1ffufcnn.Image = _wrcrObnl
_1ffufcnn.Rotation = -(9+36)
_1ffufcnn.Size = UDim2.fromOffset(_pyuklw4l, _pyuklw4l)
_1ffufcnn.ZIndex = zIndex
_1ffufcnn.Visible = false
_1ffufcnn.Parent = _nnvb1u4x
return _1ffufcnn
end
local _tcpswe50 = _lmsn0spp(19, (88+11))
_tcpswe50.ImageColor3 = Color3.new(0, 0, 0)
local _1ffufcnn = _lmsn0spp(17, (3+97))
_iushyzny._wdejlhmj:bind(_1ffufcnn, _inmyid4()
_1ffufcnn.ImageColor3 = _iushyzny._wdejlhmj._fpxytunz._h1Iswwo1
end)
local _pOwbxqno = {
_iushyzny = _iushyzny,
_1ffufcnn = _1ffufcnn,
_tcpswe50 = _tcpswe50,
_fqsnIvk3 = nil,
}
_iushyzny._Oldexx20:add(_inmyid4()
_xlsxaonm._iixejchb(_pOwbxqno)
end)
return _pOwbxqno
end
_inmyid4 _xlsxaonm._aInjdada(_pOwbxqno)
if _pOwbxqno._fqsnIvk3 or _pOwbxqno._iushyzny._Oldexx20.closed then
return
end
local _vmgycOmw = _ozvye01u.UserInputService
local _Oldexx20 = _pOwbxqno._iushyzny._Oldexx20:_qfrjjpj()
_pOwbxqno._fqsnIvk3 = {
_Oldexx20 = _Oldexx20,
gameIcon = _vmgycOmw.MouseIconEnabled,
}
_pOwbxqno._1ffufcnn.Visible, _pOwbxqno._tcpswe50.Visible = true, true
local _srqfOOnp = _inmyid4(_yjshqb3i)
_pOwbxqno._1ffufcnn.Position = UDim2.fromOffset(_yjshqb3i.X, _yjshqb3i.Y - 1)
_pOwbxqno._tcpswe50.Position = UDim2.fromOffset(_yjshqb3i.X - 1, _yjshqb3i.Y - (1+1))
end
_srqfOOnp(_OdmodOmt.location())
_Oldexx20:connect(_vmgycOmw.InputChanged, _inmyid4(_chysopfd)
if _chysopfd.UserInputType == Enum.UserInputType.MouseMovement then
_srqfOOnp(Vector2.new(_chysopfd.Position.X, _chysopfd.Position.Y))
end
end)
_vmgycOmw.MouseIconEnabled = false
_Oldexx20:connect(_vmgycOmw:GetPropertyChangedSignal(_D({(14+11),59,33,(1+38),49,(20+9),55,59,58,17,(47+11),(24+29),54,(27+29),49,(37+11)})), _inmyid4(
)
if _vmgycOmw.MouseIconEnabled then
_vmgycOmw.MouseIconEnabled = false
end
end)
end
_inmyid4 _xlsxaonm._iixejchb(_pOwbxqno)
local _fqsnIvk3 = _pOwbxqno._fqsnIvk3
if not _fqsnIvk3 then
return
end
_pOwbxqno._fqsnIvk3 = nil
_fqsnIvk3._Oldexx20:close()
_pOwbxqno._1ffufcnn.Visible, _pOwbxqno._tcpswe50.Visible = false, false
_ozvye01u.UserInputService.MouseIconEnabled = _fqsnIvk3.gameIcon
end
return table.freeze(_xlsxaonm)
end
_inmyid4 _phzj0I3.aJ()
local _aifzjs8 = _phzj0I3._lIferb1r.aJ
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aJ = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _1luar15 = _phzj0I3.a()
local _qmhjrlml = _phzj0I3.aC()
local _iwwvtpmd = _phzj0I3.aA()
_phzj0I3.c()
local _ozvye01u = _phzj0I3.k()
local _ymdwxInq,_msbepjnr = (3+2), 0.(3+1)
local _emezloki,_yxuqzkns = 2560, 39
local _awirkInt = {}
local _inmyid4 _hIf1nkqv(_qblolgpd)
if _qblolgpd == _D({0,59,36}) then
return UDim2.fromOffset(-1, 0), UDim2.new(1, (1+2), 0, (1+1))
elseif _qblolgpd == _D({24,49,50,(5+27)}) then
return UDim2.fromOffset(-1, -1), UDim2.new(0, (1+2), 1, 2)
elseif _qblolgpd == _D({6,61,51,(45+15),(24+8)}) then
return UDim2.new(1, -(1+1), 0, -1), UDim2.new(0, (1+2), 1, 2)
end
return UDim2.new(0, -1, 1, -(1+1)), UDim2.new(1, (2+1), 0, (1+1))
end
local _inmyid4 _srqfOOnp(_lOnexcnx)
local _lijnnfb6,_jowdirnu = _lOnexcnx._lijnnfb6, _lOnexcnx._jowdirnu
local _zqknlOnv,_olfqdljn = _lijnnfb6._qhjk1ra9 == _D({24,49,50,32}), _lijnnfb6._qhjk1ra9 == _D({(5+1),(42+19),51,(11+49),32})
_jowdirnu.AnchorPoint = Vector2.new(_zqknlOnv and 0 or (_olfqdljn and 1 or 0.(1+4)), 0)
_jowdirnu.Position = UDim2.new(_lijnnfb6._xzjwet84, 0, _lijnnfb6._udasst5k, _yxuqzkns)
_jowdirnu.ClipsDescendants = _lijnnfb6._uyircIuo
_jowdirnu.Size = UDim2.fromOffset(_emezloki, _lijnnfb6._1w1xqaup)
_lOnexcnx._cfybzjms.SortOrder = (_lijnnfb6.sortOrder == _D({0,49,44,32,116,24,(28+21),58,(27+24),32,60}) and {
Enum.SortOrder.Name,
} or {
Enum.SortOrder.LayoutOrder,
})[1]
_lOnexcnx._cfybzjms.HorizontalAlignment = (_zqknlOnv and {
Enum.HorizontalAlignment.Left,
} or {
(_olfqdljn and {
Enum.HorizontalAlignment.Right,
} or {
Enum.HorizontalAlignment.Center,
})[1],
})[1]
end
_inmyid4 _awirkInt.new(_iushyzny, _nnvb1u4x)
local _jowdirnu = Instance.new(_D({(13+5),(8+30),(45+8),57,49}))
_jowdirnu.BackgroundTransparency = 1
_jowdirnu.ZIndex = 100
_jowdirnu.Parent = _nnvb1u4x
local _ktmfljnw = Instance.new(_D({(1+17),(37+1),(30+23),(37+20),(20+29)}))
_ktmfljnw.BackgroundTransparency = 1
_ktmfljnw.Position = UDim2.fromOffset(0, 1)
_ktmfljnw.Size = UDim2.fromScale(1, 1)
_ktmfljnw.ZIndex = (79+21)
_ktmfljnw.Parent = _jowdirnu
local _cfybzjms = _qmhjrlml._0tcaot19(_ktmfljnw, (2+2))
_cfybzjms.VerticalAlignment = Enum.VerticalAlignment.Top
local _lOnexcnx = {
_iushyzny = _iushyzny,
_jowdirnu = _jowdirnu,
_ktmfljnw = _ktmfljnw,
_cfybzjms = _cfybzjms,
_lijnnfb6 = {
barSide = _D({(17+5),59,32,32,59,(45+12)}),
_qIgyuqn9 = 0.75,
_xzjwet84 = 0.(2+3),
_udasst5k = 0.6,
_uyircIuo = true,
_1w1xqaup = (113+87),
_qhjk1ra9 = _D({(12+11),(3+46),58,32,(2+47),(11+27)}),
sortOrder = _D({16,49,(33+17),53,(11+22),56,32}),
_fpxytunz = nil,
},
}
_srqfOOnp(_lOnexcnx)
return _lOnexcnx
end
_inmyid4 _awirkInt._iipjp1t7(_lOnexcnx, change)
if _lOnexcnx._iushyzny._Oldexx20.closed then
return
end
change(_lOnexcnx._lijnnfb6)
if _lOnexcnx._iushyzny._Oldexx20.closed then
return
end
_srqfOOnp(_lOnexcnx)
end
local _inmyid4 _0Ocjin9x(_0kjaoy9a, instance)
_0kjaoy9a:add(_inmyid4()
instance:Destroy()
end)
end
local _inmyid4 showOwned(_lOnexcnx, _mywbcx6, _ugnpmxc4, _0kjaoy9a)
local _iushyzny,_lijnnfb6 = _lOnexcnx._iushyzny, _lOnexcnx._lijnnfb6
if _iushyzny._Oldexx20.closed then
return
end
local _fpxytunz = _iushyzny._wdejlhmj._fpxytunz
local _cgveIao0 = _lijnnfb6._fpxytunz
local _0wxek14y = (_cgveIao0 and {
_cgveIao0._0wxek14y,
} or {
_fpxytunz._0wxek14y,
})[1]
local _h1Iswwo1 = (_cgveIao0 and {
_cgveIao0._h1Iswwo1,
} or {
_fpxytunz._h1Iswwo1,
})[1]
local _tcpswe50 = (_cgveIao0 and {
_cgveIao0._tcpswe50,
} or {
_fpxytunz._tcpswe50,
})[1]
local _yjuloscj = (_cgveIao0 and {
_cgveIao0._mywbcx6,
} or {
_fpxytunz._yjuloscj,
})[1]
local _gfOlI1nj = _qmhjrlml.measure(_mywbcx6, (8+6))
if _0kjaoy9a.closed then
return
end
local _lylhklcs,_txwwxd8v = _gfOlI1nj.X + (4+8), _gfOlI1nj.Y + (4+3)
local _owtv0s53 = Instance.new(_D({(3+15),(23+15),(15+38),57,(41+8)}))
_0Ocjin9x(_0kjaoy9a, _owtv0s53)
_owtv0s53.BackgroundColor3 = _0wxek14y
_owtv0s53.BackgroundTransparency = _lijnnfb6._qIgyuqn9
_owtv0s53.BorderColor3 = Color3.new(0, 0, 0)
_owtv0s53.ClipsDescendants = true
_owtv0s53.Size = UDim2.fromOffset(0, _txwwxd8v)
_owtv0s53.ZIndex = 100
_owtv0s53.Name = string._bqeolsb8(256 - math.max(1, #_mywbcx6 % 256))
local _vyxilomq = Instance.new(_D({(14+4),38,(47+6),57,49}))
_0Ocjin9x(_0kjaoy9a, _vyxilomq)
_vyxilomq.BackgroundColor3 = _0wxek14y
_vyxilomq.BackgroundTransparency = _lijnnfb6._qIgyuqn9
_vyxilomq.BorderColor3 = _tcpswe50
_vyxilomq.BorderMode = Enum.BorderMode.Inset
_vyxilomq.Size = UDim2.fromScale(1, 1)
_vyxilomq.ZIndex = (1+100)
_vyxilomq.Parent = _owtv0s53
local _y1olmm2q = Instance.new(_D({(1+17),(2+36),53,57,49}))
_0Ocjin9x(_0kjaoy9a, _y1olmm2q)
_y1olmm2q.BackgroundColor3 = Color3.new(1, 1, 1)
_y1olmm2q.BackgroundTransparency = _lijnnfb6._qIgyuqn9
_y1olmm2q.BorderSizePixel = 0
_y1olmm2q.Position = UDim2.fromOffset(1, 1)
_y1olmm2q.Size = UDim2.new(1, -(1+1), 1, -(1+1))
_y1olmm2q.ZIndex = (92+10)
_y1olmm2q.Parent = _vyxilomq
local _1Oqcbx4k = Instance.new(_D({1,(26+3),19,(5+33),53,48,(34+27),49,(48+10),32}))
_0Ocjin9x(_0kjaoy9a, _1Oqcbx4k)
_1Oqcbx4k.Color = ColorSequence.new(_iwwvtpmd.darker(_0wxek14y), _0wxek14y)
_1Oqcbx4k.Rotation = -90
_1Oqcbx4k.Parent = _y1olmm2q
local _ojzytcmn = Instance.new(_D({0,(8+41),44,32,24,53,(51+3),49,56}))
_0Ocjin9x(_0kjaoy9a, _ojzytcmn)
_ojzytcmn.BackgroundTransparency = 1
_ojzytcmn.Font = _qmhjrlml._yjuloscj()
_ojzytcmn.Text = _mywbcx6
_ojzytcmn.TextColor3 = _yjuloscj
_ojzytcmn.TextSize = 14
_ojzytcmn.TextXAlignment = Enum.TextXAlignment.Left
_ojzytcmn.Position = UDim2.fromOffset((3+1), 0)
_ojzytcmn.Size = UDim2.new(1, -(2+2), 1, 0)
_ojzytcmn.ZIndex = 103
_qmhjrlml._tcpswe50(_ojzytcmn)
_ojzytcmn.Parent = _y1olmm2q
local _rfau1mo2 = Instance.new(_D({(14+4),(13+25),53,57,(36+13)}))
_0Ocjin9x(_0kjaoy9a, _rfau1mo2)
_rfau1mo2.BackgroundColor3 = _h1Iswwo1
_rfau1mo2.BorderSizePixel = 0
_rfau1mo2.Position, _rfau1mo2.Size = _hIf1nkqv(_lijnnfb6.barSide)
_rfau1mo2.ZIndex = (70+34)
_rfau1mo2.Parent = _owtv0s53
_owtv0s53.Parent = _lOnexcnx._ktmfljnw
local _IIbpago3 = TweenInfo.new(_msbepjnr, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local _dua0ndo4 = _ozvye01u.TweenService
local _inmyid4 animate(_pyuklw4l)
local _qzfzfho5 = _dua0ndo4:Create(_owtv0s53, _IIbpago3, {Size = _pyuklw4l})
_0kjaoy9a:add(_inmyid4()
_qzfzfho5:Cancel()
end)
_qzfzfho5:Play()
end
animate(UDim2.fromOffset(_lylhklcs, _txwwxd8v))
_0kjaoy9a:spawn(_inmyid4()
local _olcxlmp = _1luar15.capture(_inmyid4()
task._bkbzvrbn(_ugnpmxc4 or _ymdwxInq)
animate(UDim2.fromOffset(0, _txwwxd8v))
task._bkbzvrbn(_msbepjnr)
end)
_0kjaoy9a:close()
if _olcxlmp then
error(_olcxlmp, 0)
end
end)
end
_inmyid4 _awirkInt._aInjdada(_lOnexcnx, _mywbcx6, _ugnpmxc4)
if _lOnexcnx._iushyzny._Oldexx20.closed then
return
end
local _0kjaoy9a = _lOnexcnx._iushyzny._Oldexx20:_qfrjjpj()
local _olcxlmp = _1luar15.capture(showOwned, _lOnexcnx, _mywbcx6, _ugnpmxc4, _0kjaoy9a)
if _olcxlmp or _0kjaoy9a.closed then
_0kjaoy9a:close()
if _olcxlmp then
error(_olcxlmp, 0)
end
end
end
return table.freeze(_awirkInt)
end
_inmyid4 _phzj0I3.aK()
local _aifzjs8 = _phzj0I3._lIferb1r.aK
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aK = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
_phzj0I3.aI()
_phzj0I3.aw()
local _posjipo6 = {}
_inmyid4 _posjipo6.new(_rzlvogoa, _ktmfljnw, _mizcOluy)
return {
_rzlvogoa = _rzlvogoa,
_ktmfljnw = _ktmfljnw,
_mizcOluy = _mizcOluy,
_xqvykgkh = 0,
}
end
_inmyid4 _posjipo6._cxOkvlo7(_ltyurt1d, _txwwxd8v)
_ltyurt1d._xqvykgkh = _ltyurt1d._xqvykgkh + 1
local _cxOkvlo7 = Instance.new(_D({(8+10),(32+6),53,57,(5+44)}))
_cxOkvlo7.BackgroundTransparency = 1
_cxOkvlo7.BorderSizePixel = 0
_cxOkvlo7.Size = UDim2.new(1, 0, 0, _txwwxd8v)
_cxOkvlo7.LayoutOrder = _ltyurt1d._xqvykgkh
_cxOkvlo7.ZIndex = 1
_cxOkvlo7.Parent = _ltyurt1d._ktmfljnw
return _cxOkvlo7
end
return table.freeze(_posjipo6)
end
_inmyid4 _phzj0I3.aL()
local _aifzjs8 = _phzj0I3._lIferb1r.aL
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aL = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _baze1lnk = _phzj0I3.aI()
_phzj0I3.b()
local _1luar15 = _phzj0I3.a()
local _qmhjrlml = _phzj0I3.aC()
local _posjipo6 = _phzj0I3.aL()
local _j1xsOznh = _phzj0I3.aH()
local _uz1wltev,_pxlOicdo,_oyxqgjo8 = 20, 5, 0.(1+4)
local _jklm0lo9 = {}
local _inmyid4 build(_ltyurt1d, _cxOkvlo7, _gwwgpilw, _pyuklw4l, _rIzty03g)
local _rzlvogoa = _ltyurt1d._rzlvogoa
local _iushyzny = _rzlvogoa._iushyzny
local _owtv0s53,_vyxilomq,_ndpwzamp = _qmhjrlml._lqerhhro(_iushyzny, _cxOkvlo7, _pyuklw4l, 5)
_owtv0s53.Position = _rIzty03g
_owtv0s53.Active = true
_qmhjrlml.sheen(_vyxilomq)
local _ojzytcmn,_mkdwcfn8 = _qmhjrlml._mywbcx6(_iushyzny, _vyxilomq, {
_mywbcx6 = _gwwgpilw._mywbcx6,
_pyuklw4l = UDim2.new(1, 0, 1, -1),
zIndex = 6,
textSize = (10+4),
})
_qmhjrlml.highlight(_iushyzny, _owtv0s53, _ndpwzamp, _D({(57+2),33,(23+9),(49+7),(48+13),58,(4+45)}), _D({(22+32),(45+11),53,(25+30),63}))
if _gwwgpilw.tooltip then
_j1xsOznh.attach(_rzlvogoa._x1iz0lni, _owtv0s53, _gwwgpilw.tooltip)
end
local _inmyid4 _benx0zbz()
local _olcxlmp = _1luar15.capture(_gwwgpilw.callback)
if _olcxlmp then
_rzlvogoa._bplhsef(_olcxlmp)
end
end
local _qkkqliob
local _gwultzoc = nil
local _qlmlrjod = 0
local _inmyid4 stopAsking()
_gwultzoc = nil
_ojzytcmn.Text = _qkkqliob._mywbcx6
_mkdwcfn8(_D({50,59,(36+22),32}))
end
_iushyzny._Oldexx20:connect(_owtv0s53.InputBegan, _inmyid4(_chysopfd)
if not _baze1lnk._ejnklppa(_rzlvogoa, _chysopfd) then
return
end
if not _gwwgpilw.doubleClick then
_benx0zbz()
return
end
if _gwultzoc then
stopAsking()
_benx0zbz()
return
end
_qlmlrjod = _qlmlrjod + 1
local _snw1ploe = _qlmlrjod
_gwultzoc = _snw1ploe
_ojzytcmn.Text = _D({21,(30+8),(48+1),116,45,(48+11),33,116,(13+26),(23+10),(33+5),49,107})
_mkdwcfn8(_D({(24+14),(16+45),39,(23+40)}))
_iushyzny._Oldexx20:_v0l0tje5(_oyxqgjo8, _inmyid4()
if _gwultzoc == _snw1ploe then
stopAsking()
end
end)
end)
_qkkqliob = {
_mywbcx6 = _gwwgpilw._mywbcx6,
setText = _inmyid4(self, _mywbcx6)
self._mywbcx6 = _mywbcx6
if not _gwultzoc then
_ojzytcmn.Text = _mywbcx6
end
end,
_qkkqliob = _inmyid4(_kurqhh2l, sibling)
_owtv0s53.Size = UDim2.new(0.5, -2, 0, _uz1wltev)
return build(_ltyurt1d, _cxOkvlo7, sibling, UDim2.new(0.(1+4), -5, 0, _uz1wltev), UDim2.new(0.(1+4), 1, 0, 0))
end,
}
return _qkkqliob
end
_inmyid4 _jklm0lo9.new(_ltyurt1d, _gwwgpilw)
local _cxOkvlo7 = _posjipo6._cxOkvlo7(_ltyurt1d, _uz1wltev + _pxlOicdo)
return build(_ltyurt1d, _cxOkvlo7, _gwwgpilw, UDim2.new(1, -4, 0, _uz1wltev), UDim2.new())
end
return table.freeze(_jklm0lo9)
end
_inmyid4 _phzj0I3.aM()
local _aifzjs8 = _phzj0I3._lIferb1r.aM
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aM = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _lunitkof = {}
_inmyid4 _lunitkof.round(_ymOwsg89, rounding, increment)
if increment and increment > 0 then
return tonumber((_D({113,(88+34),(9+92),100,50})):format(math.round(_ymOwsg89 / increment) * increment)) or _ymOwsg89
elseif rounding <= 0 then
return math._lklnqI2m(_ymOwsg89)
end
return tonumber((string.format(_D({(108+5),(79+34),(30+92),113,(20+19),(25+25)}), tostring(rounding))):format(_ymOwsg89)) or _ymOwsg89
end
_inmyid4 _lunitkof._qwbsmss6(_ymOwsg89, min, max)
if max == min then
return 0
end
return math.clamp((_ymOwsg89 - min) / (max - min), 0, 1)
end
_inmyid4 _lunitkof._rOvzfm4q(_qwbsmss6, min, max, rounding, increment)
local _ymOwsg89 = _lunitkof.round(min + (max - min) * math.clamp(_qwbsmss6, 0, 1), rounding, increment)
return math.clamp(_ymOwsg89, min, max)
end
_inmyid4 _lunitkof.sliderText(
_mywbcx6,
_ymOwsg89,
max,
_01mltds2,
_Omzkems1,
hideMax
)
if _Omzkems1 then
return string.format(_D({(111+2),(4+35),(65+45),(113+3),113,(36+3),(5+108),(5+34)}), tostring(_mywbcx6), tostring(_ymOwsg89), tostring(_01mltds2))
elseif hideMax then
return string.format(_D({113,(35+4),113,39}), tostring(_ymOwsg89), tostring(_01mltds2))
end
return string.format(_D({113,39,113,39,123,(16+97),(30+9),(102+11),(34+5)}), tostring(_ymOwsg89), tostring(_01mltds2), tostring(max), tostring(_01mltds2))
end
_inmyid4 _lunitkof.sliderLane(_a0empw7a, _vbs1tg8e)
local _vzdueyog = _vbs1tg8e > 1 and _vbs1tg8e % (1+1) == 1 and 7 or (2+4)
local _izvxqloh = _a0empw7a > 1
return {
_Iojymu7k = 1 / _vbs1tg8e,
_lylhklcs = -6,
_comdkOu9 = (_a0empw7a - 1) / _vbs1tg8e,
_ddpy0j8c = (_a0empw7a - 1) * (_vzdueyog - 6),
titleX = (_izvxqloh and {
(4 - _vzdueyog),
} or {0})[1],
titleY = _izvxqloh and 1 or 0,
}
end
_inmyid4 _lunitkof.dropdownText(_bbljwu86, _rnOkyz73)
local _mywbcx6 = _D({})
if type(_rnOkyz73) == _D({32,(22+31),54,56,(23+26)}) then
local _wlnpInjb = {}
for _kurqhh2l, _ymOwsg89 in _bbljwu86 do
if _rnOkyz73[_ymOwsg89] then
table.insert(_wlnpInjb, _ymOwsg89)
end
end
_mywbcx6 = table.concat(_wlnpInjb, _D({120,(37+79)}))
elseif type(_rnOkyz73) == _D({39,(3+29),38,61,58,(42+9)}) then
_mywbcx6 = _rnOkyz73
end
return _mywbcx6 == _D({}) and _D({122,122,(100+22)}) or _mywbcx6
end
_inmyid4 _lunitkof.offered(_bbljwu86, _rnOkyz73)
return (_rnOkyz73 and table.find(_bbljwu86, _rnOkyz73) and {_rnOkyz73} or {nil})[1]
end
_inmyid4 _lunitkof.offeredSet(_bbljwu86, _rnOkyz73)
local _mlmzzlft = {}
for _lc1Old7n, _ahpsfpmc in _rnOkyz73 do
if _ahpsfpmc and table.find(_bbljwu86, _lc1Old7n) then
_mlmzzlft[_lc1Old7n] = true
end
end
return _mlmzzlft
end
_inmyid4 _lunitkof.sameSet(a, b)
for _lc1Old7n in a do
if not b[_lc1Old7n] then
return false
end
end
for _lc1Old7n in b do
if not a[_lc1Old7n] then
return false
end
end
return true
end
_inmyid4 _lunitkof.inputText(_mywbcx6, _kfyuudy, numeric, maxLength)
if maxLength and #_mywbcx6 > maxLength then
_mywbcx6 = _mywbcx6:sub(1, maxLength)
end
if numeric and #_mywbcx6 > 0 then
local _ymOwsg89 = tonumber(_mywbcx6)
if not _ymOwsg89 or not (_ymOwsg89 > -math.huge and _ymOwsg89 < math.huge) then
return _kfyuudy
end
end
return _mywbcx6
end
return table.freeze(_lunitkof)
end
_inmyid4 _phzj0I3.aN()
local _aifzjs8 = _phzj0I3._lIferb1r.aN
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aN = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _baze1lnk = _phzj0I3.aI()
_phzj0I3.b()
local _qmhjrlml = _phzj0I3.aC()
local _IcqjiOm1 = _phzj0I3.aw()
local _lpdus1na = _phzj0I3.aG()
local _OdmodOmt = _phzj0I3.aD()
local _ideorrm3 = _phzj0I3.ax()
local _posjipo6 = _phzj0I3.aL()
local _j1xsOznh = _phzj0I3.aH()
local _lunitkof = _phzj0I3.aN()
local _IgIsvtoi,_wzOo0Ooj,_wIouljok,_fszlyfol,_pxlOicdo = (14+6), 20, 8, (9+4), (3+2)
local _u0zgIeom = {}
local _inmyid4 makeBox(_rzlvogoa, _cxOkvlo7, _0vgf11op, tooltip)
local _iushyzny = _rzlvogoa._iushyzny
local _owtv0s53,_vyxilomq,_ndpwzamp = _qmhjrlml._lqerhhro(_iushyzny, _cxOkvlo7, UDim2.new(1,
-4, 0, _IgIsvtoi), (1+4))
_owtv0s53.Position = UDim2.fromOffset(0, _0vgf11op)
_owtv0s53.Active = true
_qmhjrlml.sheen(_vyxilomq)
local _1ffufcnn = _qmhjrlml._mywbcx6(_iushyzny, _vyxilomq, {
_mywbcx6 = _D({106}),
_qhjk1ra9 = Vector2.new(0, 0.(2+3)),
_rIzty03g = UDim2.new(1, -(1+15), 0.5, 0),
_pyuklw4l = UDim2.fromOffset(12, 12),
zIndex = 7,
textSize = (6+7),
})
local _lzkrsoaj = _qmhjrlml._mywbcx6(_iushyzny, _vyxilomq, {
_mywbcx6 = _D({122,(64+58),(2+120)}),
_rIzty03g = UDim2.fromOffset((4+1), -1),
_pyuklw4l = UDim2.new(1, -5, 1, 0),
zIndex = (6+1),
textSize = (9+5),
xAlignment = Enum.TextXAlignment.Left,
wrapped = true,
})
_qmhjrlml.highlight(_iushyzny, _owtv0s53, _ndpwzamp, _D({(3+56),(31+2),(19+13),(4+52),(54+7),(47+11),49}), _D({(3+51),(41+15),(1+52),(6+49),(25+38)}))
if tooltip then
_j1xsOznh.attach(_rzlvogoa._x1iz0lni, _owtv0s53, tooltip)
end
return _owtv0s53, _1ffufcnn, _lzkrsoaj
end
local _inmyid4 makeList(_rzlvogoa)
local _iushyzny = _rzlvogoa._iushyzny
local _0tcaot19 = _qmhjrlml._vuj1zm4g(_iushyzny, _rzlvogoa._nnvb1u4x, {
_pyuklw4l = UDim2.new(),
zIndex = 20,
_igokdx52 = _D({54,56,53,(46+9),(57+6)}),
_Ig0imlmm = _D({54,(40+16),53,55,(6+57)}),
_ytblfa4b = false,
_fIsIqdef = true,
})
local _lhouzhon = _qmhjrlml._vuj1zm4g(_iushyzny, _0tcaot19, {
_pyuklw4l = UDim2.fromScale(1, 1),
zIndex = (9+12),
_igokdx52 = _D({57,53,(59+2),58}),
_pxvuhumu = true,
})
local _xhhskhoo = Instance.new(_D({7,(26+29),38,59,56,(48+8),(6+55),58,(33+18),(14+4),(15+23),53,57,(36+13)}))
_xhhskhoo.BackgroundTransparency = 1
_xhhskhoo.BorderSizePixel = 0
_xhhskhoo.CanvasSize = UDim2.new()
_xhhskhoo.Size = UDim2.fromScale(1, 1)
_xhhskhoo.ZIndex = 21
_xhhskhoo.TopImage = _D({(32+6),54,44,53,(33+6),39,49,32,(19+91),123,123,(8+24),(39+10),44,32,(3+30),(18+20),49,39,123,33,(50+11),(36+87),(4+3),55,(13+25),(25+34),(21+35),56,123,39,55,38,59,(9+47),(51+5),121,(27+30),(30+31),48,48,56,49,(81+41),36,58,(13+38)})
_xhhskhoo.BottomImage = _D({(32+6),(52+2),(8+36),(21+32),39,39,(28+21),(6+26),110,123,(118+5),32,(23+26),(22+22),32,(3+30),(6+32),49,(21+18),(91+32),33,(38+23),(106+17),7,55,(22+16),(51+8),(29+27),56,123,(8+31),(54+1),38,(46+13),(44+12),56,(14+107),(2+55),(49+12),(18+30),(8+40),(22+34),49,(41+81),36,(26+32),51})
_xhhskhoo.ScrollBarThickness = _rzlvogoa._ycu1llkg and (14+1) or (2+1)
_iushyzny._wdejlhmj:bind(_xhhskhoo, _inmyid4()
_xhhskhoo.ScrollBarImageColor3 = _iushyzny._wdejlhmj._fpxytunz._h1Iswwo1
end)
_xhhskhoo.Parent = _lhouzhon
_qmhjrlml._0tcaot19(_xhhskhoo)
return _0tcaot19, _xhhskhoo
end
local _inmyid4 build(_ltyurt1d, _mywbcx6, tooltip, _bbljwu86, core)
local _rzlvogoa = _ltyurt1d._rzlvogoa
local _iushyzny = _rzlvogoa._iushyzny
local _Oldexx20 = _iushyzny._Oldexx20
local _0vgf11op = (_mywbcx6 and {_fszlyfol} or {0})[1]
local _cxOkvlo7 = _posjipo6._cxOkvlo7(_ltyurt1d, _0vgf11op + _IgIsvtoi + _pxlOicdo)
if _mywbcx6 then
_qmhjrlml._mywbcx6(_iushyzny, _cxOkvlo7, {
_mywbcx6 = _mywbcx6,
_pyuklw4l = UDim2.new(1, 0, 0, (2+8)),
zIndex = (2+3),
textSize = (13+1),
xAlignment = Enum.TextXAlignment.Left,
yAlignment = Enum.TextYAlignment.Bottom,
})
end
local _owtv0s53,_1ffufcnn,_lzkrsoaj = makeBox(_rzlvogoa, _cxOkvlo7, _0vgf11op, tooltip)
local _0tcaot19,_xhhskhoo = makeList(_rzlvogoa)
local _kxvigkoq = {}
local _0lk1b1i8 = _Oldexx20:_qfrjjpj()
local _vbs1tg8e = 0
local _inmyid4 _srqfOOnp()
_0tcaot19.Position = UDim2.fromOffset(_owtv0s53.AbsolutePosition.X, _owtv0s53.AbsolutePosition.Y + _IgIsvtoi + 1)
_0tcaot19.Size = UDim2.fromOffset(_owtv0s53.AbsoluteSize.X + 0.(3+2), math.min(_vbs1tg8e, _wIouljok) * _wzOo0Ooj + 1)
end
local _inmyid4 redraw()
_lzkrsoaj.Text = core._lzkrsoaj()
for _ymOwsg89, _mkdwcfn8 in _kxvigkoq do
_mkdwcfn8(core._rnOkyz73(_ymOwsg89) and _D({(10+43),55,55,(37+12),(49+9),32}) or _D({(5+45),59,(23+35),(18+14)}))
end
end
local _inmyid4 rebuild(offered)
_0lk1b1i8:close()
_0lk1b1i8 = _Oldexx20:_qfrjjpj()
for _kurqhh2l, _qfrjjpj in _xhhskhoo:GetChildren()do
if _qfrjjpj:IsA(_D({(4+14),(1+37),(13+40),(4+53),(16+33)})) then
_qfrjjpj:Destroy()
end
end
table._mfciOOei(_kxvigkoq)
_vbs1tg8e = #offered
for _a0empw7a, _ymOwsg89 in offered do
local _Oz1qkn2a = _qmhjrlml._vuj1zm4g(_iushyzny, _xhhskhoo, {
_pyuklw4l = UDim2.new(1, -1, 0, _wzOo0Ooj),
zIndex = 23,
_igokdx52 = _D({(47+10),(26+27),61,58}),
_Ig0imlmm = _D({(58+1),(30+3),(17+15),56,61,(9+49),(9+40)}),
_fIsIqdef = true,
layoutOrder = _a0empw7a,
})
_Oz1qkn2a.BorderMode = Enum.BorderMode.Middle
local _ojzytcmn,_mkdwcfn8 = _qmhjrlml._mywbcx6(_iushyzny, _Oz1qkn2a, {
_mywbcx6 = _ymOwsg89,
_rIzty03g = UDim2.fromOffset((1+5), 0),
_pyuklw4l = UDim2.new(1, -(1+5), 1, 0),
zIndex = (9+16),
textSize = 14,
xAlignment = Enum.TextXAlignment.Left,
})
_kxvigkoq[_ymOwsg89] = _mkdwcfn8
_qmhjrlml.hover(_0lk1b1i8, _Oz1qkn2a, _inmyid4()
_Oz1qkn2a.ZIndex = 24
end, _inmyid4()
_Oz1qkn2a.ZIndex = 23
end)
_0lk1b1i8:connect(_ojzytcmn.InputBegan, _inmyid4(_chysopfd)
if _OdmodOmt._ejnklppa(_chysopfd) then
core.click(_ymOwsg89)
end
end)
end
_xhhskhoo.CanvasSize = UDim2.fromOffset(0, _vbs1tg8e * _wzOo0Ooj + 1)
_srqfOOnp()
redraw()
end
_Oldexx20:connect(_owtv0s53:GetPropertyChangedSignal(_D({21,(21+33),(26+13),59,56,33,32,(22+27),4,59,39,(8+53),32,61,59,(25+33)})), _srqfOOnp)
_Oldexx20:connect(_owtv0s53.InputBegan, _inmyid4(_chysopfd)
if not _baze1lnk._ejnklppa(_rzlvogoa, _chysopfd) then
return
end
local _zObovOnb = _rzlvogoa._zObovOnb
if _lpdus1na.isOpen(_zObovOnb, _0tcaot19) then
_lpdus1na.close(_zObovOnb, _0tcaot19)
return
end
_srqfOOnp()
_0tcaot19.Visible = true
_1ffufcnn.Rotation = 90
_lpdus1na._aInjdada(_zObovOnb, {
_vuj1zm4g = _0tcaot19,
_qhjk1ra9 = _owtv0s53,
close = _inmyid4()
_0tcaot19.Visible = false
_1ffufcnn.Rotation = 0
end,
})
end)
rebuild(_bbljwu86)
return {
redraw = redraw,
rebuild = rebuild,
_cxOkvlo7 = _cxOkvlo7,
}
end
_inmyid4 _u0zgIeom.single(_ltyurt1d, _bexlogx, _gwwgpilw)
local _rzlvogoa = _ltyurt1d._rzlvogoa
local _wgf1eye4 = _ideorrm3.new(_rzlvogoa._bplhsef)
local _ipkd1gor
local _tI0cef4w
local _inmyid4 tell(_ymOwsg89)
_wgf1eye4:fire(_ymOwsg89)
_rzlvogoa._wgf1eye4:fire()
end
_ipkd1gor = {
_bexlogx = _bexlogx,
_ymOwsg89 = _lunitkof.offered(_gwwgpilw._bbljwu86, _gwwgpilw.default),
_bbljwu86 = table._pgjgIl1q(_gwwgpilw._bbljwu86),
_jaqotuet = _inmyid4(self, _ymOwsg89)
if _ymOwsg89 == self._ymOwsg89 or (_ymOwsg89 ~= nil and not table.find(self._bbljwu86, _ymOwsg89)) then
return
end
if _ymOwsg89 == nil and not _gwwgpilw.allowNull then
return
end
self._ymOwsg89 = _ymOwsg89
_tI0cef4w.redraw()
tell(_ymOwsg89)
end,
setValues = _inmyid4(self, _bbljwu86)
self._bbljwu86 = table._pgjgIl1q(_bbljwu86)
local _mlmzzlft = _lunitkof.offered(self._bbljwu86, self._ymOwsg89)
local _ulvOupos = _mlmzzlft ~= self._ymOwsg89 and _gwwgpilw.allowNull == true
if _ulvOupos then
self._ymOwsg89 = _mlmzzlft
end
_tI0cef4w.rebuild(self._bbljwu86)
if _ulvOupos then
tell(_mlmzzlft)
end
end,
onChanged = _inmyid4(_kurqhh2l, callback)
return _wgf1eye4:connect(callback)
end,
setVisible = _inmyid4(_kurqhh2l, _ytblfa4b)
_tI0cef4w._cxOkvlo7.Visible = _ytblfa4b
end,
}
_tI0cef4w = build(_ltyurt1d, _gwwgpilw._mywbcx6, _gwwgpilw.tooltip, _ipkd1gor._bbljwu86, {
_rnOkyz73 = _inmyid4(_ymOwsg89)
return _ipkd1gor._ymOwsg89 == _ymOwsg89
end,
click = _inmyid4(_ymOwsg89)
_ipkd1gor:_jaqotuet((_ipkd1gor._ymOwsg89 == _ymOwsg89 and {nil} or {_ymOwsg89})[1])
end,
_lzkrsoaj = _inmyid4()
return _lunitkof.dropdownText(_ipkd1gor._bbljwu86, _ipkd1gor._ymOwsg89)
end,
})
_IcqjiOm1.add(_ltyurt1d._mizcOluy, {
_bexlogx = _bexlogx,
save = _inmyid4()
return _ipkd1gor._ymOwsg89 or false
end,
load = _inmyid4(_0kjgyrjv)
if _0kjgyrjv == false then
_ipkd1gor:_jaqotuet(nil)
elseif type(_0kjgyrjv) == _D({(32+7),(5+27),(32+6),(4+57),(43+15),51}) then
_ipkd1gor:_jaqotuet(_0kjgyrjv)
end
end,
})
return _ipkd1gor
end
_inmyid4 _u0zgIeom.multi(_ltyurt1d, _bexlogx, _gwwgpilw)
local _rzlvogoa = _ltyurt1d._rzlvogoa
local _wgf1eye4 = _ideorrm3.new(_rzlvogoa._bplhsef)
local _Iebjtaot = {}
local _IpOOz1hg = _gwwgpilw.default or {}
for _kurqhh2l, _ymOwsg89 in _IpOOz1hg do
_Iebjtaot[_ymOwsg89] = true
end
local _ipkd1gor
local _tI0cef4w
local _inmyid4 tell(_ymOwsg89)
_wgf1eye4:fire(_ymOwsg89)
_rzlvogoa._wgf1eye4:fire()
end
local _inmyid4 _bhph103n(_rnOkyz73)
return _gwwgpilw.allowNull == true or _lvzfOwbp(_rnOkyz73) ~= nil
end
_ipkd1gor = {
_bexlogx = _bexlogx,
_ymOwsg89 = _lunitkof.offeredSet(_gwwgpilw._bbljwu86, _Iebjtaot),
_bbljwu86 = table._pgjgIl1q(_gwwgpilw._bbljwu86),
_jaqotuet = _inmyid4(self, _ymOwsg89)
local _rnOkyz73 = _lunitkof.offeredSet(self._bbljwu86, _ymOwsg89)
if _lunitkof.sameSet(_rnOkyz73, self._ymOwsg89) or not _bhph103n(_rnOkyz73) then
return
end
self._ymOwsg89 = _rnOkyz73
_tI0cef4w.redraw()
tell(_rnOkyz73)
end,
setValues = _inmyid4(self, _bbljwu86)
self._bbljwu86 = table._pgjgIl1q(_bbljwu86)
local _mlmzzlft = _lunitkof.offeredSet(self._bbljwu86, self._ymOwsg89)
local _ulvOupos = not _lunitkof.sameSet(_mlmzzlft, self._ymOwsg89) and _bhph103n(_mlmzzlft)
if _ulvOupos then
self._ymOwsg89 = _mlmzzlft
end
_tI0cef4w.rebuild(self._bbljwu86)
if _ulvOupos then
tell(_mlmzzlft)
end
end,
onChanged = _inmyid4(_kurqhh2l, callback)
return _wgf1eye4:connect(callback)
end,
setVisible = _inmyid4(_kurqhh2l, _ytblfa4b)
_tI0cef4w._cxOkvlo7.Visible = _ytblfa4b
end,
}
_tI0cef4w = build(_ltyurt1d, _gwwgpilw._mywbcx6, _gwwgpilw.tooltip, _ipkd1gor._bbljwu86, {
_rnOkyz73 = _inmyid4(_ymOwsg89)
return _ipkd1gor._ymOwsg89[_ymOwsg89] == true
end,
click = _inmyid4(_ymOwsg89)
local _rnOkyz73 = table._pgjgIl1q(_ipkd1gor._ymOwsg89)
if _rnOkyz73[_ymOwsg89] then
_rnOkyz73[_ymOwsg89] = nil
else
_rnOkyz73[_ymOwsg89] = true
end
_ipkd1gor:_jaqotuet(_rnOkyz73)
end,
_lzkrsoaj = _inmyid4()
return _lunitkof.dropdownText(_ipkd1gor._bbljwu86, _ipkd1gor._ymOwsg89)
end,
})
_IcqjiOm1.add(_ltyurt1d._mizcOluy, {
_bexlogx = _bexlogx,
save = _inmyid4()
local _rnOkyz73 = {}
for _kurqhh2l, _ymOwsg89 in _ipkd1gor._bbljwu86 do
if _ipkd1gor._ymOwsg89[_ymOwsg89] then
table.insert(_rnOkyz73, _ymOwsg89)
end
end
return _rnOkyz73
end,
load = _inmyid4(_0kjgyrjv)
if type(_0kjgyrjv) ~= _D({(28+4),53,(17+37),56,49}) then
return
end
local _ymOwsg89 = {}
for _kurqhh2l, _lc1Old7n in _0kjgyrjv do
if type(_lc1Old7n) == _D({(16+23),32,38,(39+22),(52+6),(15+36)}) then
_ymOwsg89[_lc1Old7n] = true
end
end
_ipkd1gor:_jaqotuet(_ymOwsg89)
end,
})
return _ipkd1gor
end
return table.freeze(_u0zgIeom)
end
_inmyid4 _phzj0I3.aO()
local _aifzjs8 = _phzj0I3._lIferb1r.aO
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aO = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _baze1lnk = _phzj0I3.aI()
_phzj0I3.b()
local _1luar15 = _phzj0I3.a()
local _ps01pier = _phzj0I3._kurqhh2l()
local _qmhjrlml = _phzj0I3.aC()
local _OdmodOmt = _phzj0I3.aD()
local _lwkbI1d = _phzj0I3.c()
local _ozvye01u = _phzj0I3.k()
local _ideorrm3 = _phzj0I3.ax()
local _posjipo6 = _phzj0I3.aL()
local _pxlOicdo,_0gjosoou,_fj0Ixxov,_fnu1uaow,_wxjrbOox = 5, 1.6, 1.09375, 0.95, 0.(5+2)
local _lqlllioy,_icmvikoz,_mpczpajd,_Ifgefhp0 = 6, 5, (5+1), 2
local _lxzcdgp1 = 96
local _nbgrqinc,_lxyOw0p2 = (11+1), 14
local _lf0rtip3,_fe1qw0p4 = _D({38,54,(18+26),53,39,(3+36),(35+14),(22+10),61,48,(93+17),(16+107),(77+46),101,(40+63),101,(23+85),(48+60),101,97,103,(34+66),(69+28),(20+76)}), 0.4
local _Idft0pp5,_zvhd0xp6,_miqftmp7 = 0.(75+10), 0.7, 0.45
local _inmyid4 idle()
return Color3.fromRGB(51, 51, 51)
end
local _inmyid4 selectedColor()
return Color3.new(0.133333, 0.34902, 0.0980392)
end
local _inmyid4 selectedOutline()
return Color3.fromRGB((10+60), (57+103), 50)
end
local _coifhIp8 = {}
_inmyid4 _coifhIp8.new(_ltyurt1d, _gwwgpilw)
local _rzlvogoa = _ltyurt1d._rzlvogoa
local _iushyzny = _rzlvogoa._iushyzny
local _Oldexx20 = _iushyzny._Oldexx20
local _Oglzcnp9,_xqvykgkh = math.max(_gwwgpilw._Oglzcnp9 or _lqlllioy, 1), math.max(_gwwgpilw._xqvykgkh, 1)
local _ejnklppa = _ideorrm3.new(_rzlvogoa._bplhsef)
local _inmyid4 heightFor(_qblolgpd)
return _xqvykgkh * _qblolgpd + (_xqvykgkh - 1) * _icmvikoz + (1+1) * _mpczpajd
end
local _cxOkvlo7 = _posjipo6._cxOkvlo7(_ltyurt1d, heightFor(_lxzcdgp1) + _pxlOicdo)
local _owtv0s53,_vyxilomq,_ndpwzamp = _qmhjrlml._lqerhhro(_iushyzny, _cxOkvlo7, UDim2.new(1,
-4, 0, heightFor(_lxzcdgp1)), 5)
_qmhjrlml.sheen(_vyxilomq)
_qmhjrlml.highlight(_iushyzny, _owtv0s53, _ndpwzamp, _D({(39+20),33,32,56,(45+16),58,(35+14)}), _D({54,(1+55),(3+50),(3+52),(34+29)}))
local _xhhskhoo = Instance.new(_D({(1+6),(47+8),38,59,(10+46),(44+12),(45+16),(6+52),51,18,38,(25+28),57,(38+11)}))
_xhhskhoo.BackgroundTransparency = 1
_xhhskhoo.BorderSizePixel = 0
_xhhskhoo.Size = UDim2.fromScale(1, 1)
_xhhskhoo.CanvasSize = UDim2.new()
_xhhskhoo.AutomaticCanvasSize = Enum.AutomaticSize.Y
_xhhskhoo.TopImage = _D({})
_xhhskhoo.BottomImage = _D({})
_xhhskhoo.ScrollBarThickness = 0
_xhhskhoo.ClipsDescendants = true
_xhhskhoo.ZIndex = (5+2)
_xhhskhoo.Parent = _vyxilomq
local _vjxigin7 = Instance.new(_D({1,(10+19),(1+3),(19+34),48,(44+4),61,(49+9),51}))
_vjxigin7.PaddingTop = UDim.new(0, _mpczpajd)
_vjxigin7.PaddingBottom = UDim.new(0, _mpczpajd)
_vjxigin7.PaddingLeft = UDim.new(0, _mpczpajd)
_vjxigin7.PaddingRight = UDim.new(0, _mpczpajd)
_vjxigin7.Parent = _xhhskhoo
local _ianlhbpb = Instance.new(_D({1,29,(11+8),(34+4),61,(22+26),(12+12),53,45,(36+23),33,(15+17)}))
_ianlhbpb.CellPadding = UDim2.fromOffset(_icmvikoz, _icmvikoz)
_ianlhbpb.CellSize = UDim2.fromOffset(_lxzcdgp1, _lxzcdgp1)
_ianlhbpb.FillDirection = Enum.FillDirection.Horizontal
_ianlhbpb.SortOrder = Enum.SortOrder.LayoutOrder
_ianlhbpb.Parent = _xhhskhoo
local _inmyid4 fit()
local _lylhklcs = _xhhskhoo.AbsoluteSize.X
if _lylhklcs <= 0 then
return
end
local _rxObjnpc = _lylhklcs - (1+1) * _mpczpajd - (_Oglzcnp9 - 1) * _icmvikoz
local _qblolgpd = math.max(math._lklnqI2m((_rxObjnpc - _Ifgefhp0) / _Oglzcnp9), 16)
local _nplrfepe = math.max(_rxObjnpc - _qblolgpd * _Oglzcnp9, 0)
_ianlhbpb.CellSize = UDim2.fromOffset(_qblolgpd, _qblolgpd)
_vjxigin7.PaddingLeft = UDim.new(0, _mpczpajd + math._lklnqI2m(_nplrfepe / 2))
_vjxigin7.PaddingRight = UDim.new(0, _mpczpajd + math.ceil(_nplrfepe / (1+1)))
_cxOkvlo7.Size = UDim2.new(1, 0, 0, heightFor(_qblolgpd) + _pxlOicdo)
_owtv0s53.Size = UDim2.new(1, -(2+2), 0, heightFor(_qblolgpd))
end
_Oldexx20:connect(_xhhskhoo:GetPropertyChangedSignal(_D({21,(4+50),39,(30+29),(43+13),33,(24+8),49,(6+1),61,46,49})), fit)
fit()
local _mfukdleb = nil
if _gwwgpilw._mfukdleb then
_mfukdleb = _qmhjrlml._mywbcx6(_iushyzny, _vyxilomq, {
_mywbcx6 = _gwwgpilw._mfukdleb,
_pyuklw4l = UDim2.fromScale(1, 1),
zIndex = (2+6),
textSize = (7+7),
_Ia111rmo = _D({(13+35),(32+29),(45+12)}),
_ytblfa4b = false,
})
end
local _fzkagupf = {}
local _bhfnIzpg = TweenInfo.new(0.(5+10), Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
local _jt0tnxph = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local _inmyid4 settle(_zb1a1cpr)
if _zb1a1cpr._qzfzfho5 then
_zb1a1cpr._qzfzfho5:Cancel()
end
local _pyuklw4l = _zb1a1cpr._n1qphqq0 * ((_zb1a1cpr._ejnklppa and {_fnu1uaow} or {
(_zb1a1cpr.hovered and {_fj0Ixxov} or {1})[1],
})[1])
local _qzfzfho5 = _ozvye01u.TweenService:Create(_zb1a1cpr._lmsn0spp, _bhfnIzpg, {
Size = UDim2.fromScale(_pyuklw4l, _pyuklw4l),
})
_zb1a1cpr._qzfzfho5 = _qzfzfho5
_qzfzfho5:Play()
end
local _inmyid4 _1nyiod4r(_zb1a1cpr, animate)
local _xdvqqrpi = (_zb1a1cpr._zarilfdn and {
(selectedColor()),
} or {
(idle()),
})[1]
local _gfldqIpj = (_zb1a1cpr._zarilfdn and {_miqftmp7} or {
(_zb1a1cpr.hovered and {_zvhd0xp6} or {_Idft0pp5})[1],
})[1]
_zb1a1cpr._tcpswe50.Enabled = _zb1a1cpr._zarilfdn
if _zb1a1cpr._csOgxcpk then
_zb1a1cpr._csOgxcpk:Cancel()
_zb1a1cpr._csOgxcpk = nil
end
if animate then
local _csOgxcpk = _ozvye01u.TweenService:Create(_zb1a1cpr._qkkqliob, _jt0tnxph, {
BackgroundColor3 = _xdvqqrpi,
BackgroundTransparency = _gfldqIpj,
})
_zb1a1cpr._csOgxcpk = _csOgxcpk
_csOgxcpk:Play()
else
_zb1a1cpr._qkkqliob.BackgroundColor3 = _xdvqqrpi
_zb1a1cpr._qkkqliob.BackgroundTransparency = _gfldqIpj
end
end
local _inmyid4 resemble(_ojzytcmn, _xwqaIypm)
_ojzytcmn.FontFace = _xwqaIypm.FontFace
_ojzytcmn.TextSize = _xwqaIypm.TextSize
_ojzytcmn.TextColor3 = _xwqaIypm.TextColor3
_ojzytcmn.TextTransparency = _xwqaIypm.TextTransparency
_ojzytcmn.TextStrokeColor3 = _xwqaIypm.TextStrokeColor3
_ojzytcmn.TextStrokeTransparency = _xwqaIypm.TextStrokeTransparency
_ojzytcmn.TextXAlignment = _xwqaIypm.TextXAlignment
_ojzytcmn.TextYAlignment = _xwqaIypm.TextYAlignment
_ojzytcmn.TextWrapped = _xwqaIypm.TextWrapped
_ojzytcmn.TextScaled = _xwqaIypm.TextScaled
_ojzytcmn.TextTruncate = _xwqaIypm.TextTruncate
_ojzytcmn.RichText = _xwqaIypm.RichText
_ojzytcmn.LineHeight = _xwqaIypm.LineHeight
_ojzytcmn.AnchorPoint = _xwqaIypm.AnchorPoint
_ojzytcmn.Position = _xwqaIypm.Position
_ojzytcmn.Size = _xwqaIypm.Size
for _kurqhh2l, modifier in _xwqaIypm:GetChildren()do
if modifier:IsA(_D({1,29,(2+5),(1+31),(3+35),59,(33+30),49})) then
local _o1svIg4i = Instance.new(_D({1,29,7,32,(8+30),59,63,(3+46)}))
_o1svIg4i.Color = modifier.Color
_o1svIg4i.Thickness = modifier.Thickness
_o1svIg4i.Transparency = modifier.Transparency
_o1svIg4i.ApplyStrokeMode = modifier.ApplyStrokeMode
_o1svIg4i.LineJoinMode = modifier.LineJoinMode
_o1svIg4i.Parent = _ojzytcmn
elseif modifier:IsA(_D({1,29,0,(36+13),(39+5),32,(1+6),(4+57),46,(44+5),23,59,(10+48),39,32,(20+18),(15+38),61,58,32})) then
local _jujztbpl = Instance.new(_D({1,29,0,(6+43),(24+20),(14+18),(3+4),61,(25+21),49,(1+22),59,58,(18+21),(10+22),38,53,(6+55),58,32}))
_jujztbpl.MinTextSize = modifier.MinTextSize
_jujztbpl.MaxTextSize = modifier.MaxTextSize
_jujztbpl.Parent = _ojzytcmn
elseif modifier:IsA(_D({1,29,(3+1),53,48,(37+11),61,58,(17+34)})) then
local _pxvuhumu = Instance.new(_D({1,29,4,53,(35+13),48,61,(37+21),(27+24)}))
_pxvuhumu.PaddingTop = modifier.PaddingTop
_pxvuhumu.PaddingBottom = modifier.PaddingBottom
_pxvuhumu.PaddingLeft = modifier.PaddingLeft
_pxvuhumu.PaddingRight = modifier.PaddingRight
_pxvuhumu.Parent = _ojzytcmn
end
end
end
local _inmyid4 makeTitle(_qkkqliob, _0kjaoy9a)
local _xwqaIypm = nil
local _qlmlrjod = _gwwgpilw._wIxsgmpo
if _qlmlrjod then
local _lzhdtO0,_ftpc1vpn = pcall(_qlmlrjod)
if _lzhdtO0 and _ftpc1vpn then
_xwqaIypm = _ftpc1vpn
end
end
assert(not _0kjaoy9a.closed, _D({19,(25+28),(37+19),56,(22+27),(2+36),45,(32+84),39,55,59,36,49,116,55,56,59,39,(17+32),(29+19),116,35,60,(2+59),56,49,116,57,53,63,61,58,51,(27+89),53,116,32,61,32,(6+50),(1+48)}))
if _xwqaIypm then
local _wIxsgmpo = _lwkbI1d._0Ocjin9x(_0kjaoy9a, Instance.new(_D({0,(11+38),(25+19),32,24,53,54,(27+22),56})))
_wIxsgmpo.BackgroundTransparency = 1
_wIxsgmpo.BorderSizePixel = 0
_wIxsgmpo.ZIndex = (7+3)
if not _1luar15.capture(resemble, _wIxsgmpo, _xwqaIypm) then
_wIxsgmpo.Parent = _qkkqliob
return _wIxsgmpo
end
_wIxsgmpo:Destroy()
end
local _wIxsgmpo = _qmhjrlml._mywbcx6(_iushyzny, _qkkqliob, {
_mywbcx6 = _D({}),
_rIzty03g = UDim2.new(0, 0, 1, -_lxyOw0p2 - (1+1)),
_pyuklw4l = UDim2.new(1, 0, 0, _lxyOw0p2),
zIndex = 10,
textSize = _nbgrqinc,
engineStroke = true,
})
_wIxsgmpo.TextTruncate = Enum.TextTruncate.AtEnd
return _wIxsgmpo
end
local _inmyid4 makeOwned(_vwzrjwbd, _0kjaoy9a)
local _qkkqliob = _lwkbI1d._0Ocjin9x(_0kjaoy9a, Instance.new(_D({(13+16),(19+38),53,51,(36+13),(6+16),33,(5+27),32,(44+15),58})))
_qkkqliob.AutoButtonColor = false
_qkkqliob.Image = _D({})
_qkkqliob.BorderSizePixel = 0
_qkkqliob.ZIndex = 8
local _tcpswe50 = _lwkbI1d._0Ocjin9x(_0kjaoy9a, Instance.new(_D({1,(6+23),(6+1),32,38,(42+17),(48+15),(1+48)})))
_tcpswe50.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
_tcpswe50.Color = selectedOutline()
_tcpswe50.Thickness = 1
_tcpswe50.Enabled = false
_tcpswe50.Parent = _qkkqliob
local _lmsn0spp = _lwkbI1d._0Ocjin9x(_0kjaoy9a, Instance.new(_D({(8+21),(40+17),53,51,(45+4),24,53,(23+31),49,56})))
_lmsn0spp.AnchorPoint = Vector2.new(0.5, 0.(1+4))
_lmsn0spp.Position = UDim2.fromScale(0.(3+2), 0.(2+3))
_lmsn0spp.Size = UDim2.fromScale(_0gjosoou, _0gjosoou)
_lmsn0spp.BackgroundTransparency = 1
_lmsn0spp.BorderSizePixel = 0
_lmsn0spp.ScaleType = Enum.ScaleType.Fit
_lmsn0spp.ZIndex = (3+6)
_lmsn0spp.Parent = _qkkqliob
local _1jitrlpq = _lwkbI1d._0Ocjin9x(_0kjaoy9a, Instance.new(_D({(24+5),57,53,51,49,24,(34+19),(40+14),49,56})))
_1jitrlpq.AnchorPoint = Vector2.new(0.5, 0.(1+4))
_1jitrlpq.Position = UDim2.fromScale(0.5, 0.5)
_1jitrlpq.Size = UDim2.fromScale(_fe1qw0p4, _fe1qw0p4)
_1jitrlpq.BackgroundTransparency = 1
_1jitrlpq.BorderSizePixel = 0
_1jitrlpq.Image = _lf0rtip3
_1jitrlpq.ImageColor3 = Color3.new(0, 0, 0)
_1jitrlpq.ImageTransparency = 0.(13+62)
_1jitrlpq.ZIndex = (6+2)
_1jitrlpq.Parent = _lmsn0spp
local _zb1a1cpr = {
_Oldexx20 = _0kjaoy9a,
_qkkqliob = _qkkqliob,
_tcpswe50 = _tcpswe50,
_lmsn0spp = _lmsn0spp,
_wIxsgmpo = makeTitle(_qkkqliob, _0kjaoy9a),
view = nil,
_n1qphqq0 = _0gjosoou,
_qzfzfho5 = nil,
_csOgxcpk = nil,
_zarilfdn = false,
hovered = false,
_ejnklppa = false,
}
_0kjaoy9a:add(_inmyid4()
if _zb1a1cpr.view and _zb1a1cpr.view.Parent == _zb1a1cpr._qkkqliob then
_zb1a1cpr.view.Parent = nil
_zb1a1cpr.view = nil
end
end)
_0kjaoy9a:add(_inmyid4()
if _zb1a1cpr._qzfzfho5 then
_zb1a1cpr._qzfzfho5:Cancel()
end
end)
_0kjaoy9a:add(_inmyid4()
if _zb1a1cpr._csOgxcpk then
_zb1a1cpr._csOgxcpk:Cancel()
end
end)
_1nyiod4r(_zb1a1cpr, false)
_qmhjrlml.hover(_0kjaoy9a, _qkkqliob, _inmyid4()
_zb1a1cpr.hovered = true
_1nyiod4r(_zb1a1cpr, true)
settle(_zb1a1cpr)
end, _inmyid4()
_zb1a1cpr.hovered = false
_zb1a1cpr._ejnklppa = false
_1nyiod4r(_zb1a1cpr, true)
settle(_zb1a1cpr)
end)
_0kjaoy9a:connect(_qkkqliob.InputBegan, _inmyid4(_chysopfd)
if _baze1lnk._ejnklppa(_rzlvogoa, _chysopfd) then
_zb1a1cpr._ejnklppa = true
settle(_zb1a1cpr)
_ejnklppa:fire(_vwzrjwbd, false)
elseif _baze1lnk.secondary(_rzlvogoa, _chysopfd) then
_ejnklppa:fire(_vwzrjwbd, true)
end
end)
_0kjaoy9a:connect(_qkkqliob.InputEnded, _inmyid4(_chysopfd)
if _zb1a1cpr._ejnklppa and _OdmodOmt._ejnklppa(_chysopfd) then
_zb1a1cpr._ejnklppa = false
settle(_zb1a1cpr)
end
end)
_qkkqliob.Parent = _xhhskhoo
return _zb1a1cpr
end
local _inmyid4 make(_vwzrjwbd)
local _0kjaoy9a = _Oldexx20:_qfrjjpj()
local _lzhdtO0,_zb1a1cpr = xpcall(makeOwned, _1luar15.traceback, _vwzrjwbd, _0kjaoy9a)
if not _lzhdtO0 then
_0kjaoy9a:close()
error(_zb1a1cpr, 0)
end
return _zb1a1cpr
end
local _kpph1qps = 0
local _inmyid4 _vuzIbe1n(_lyler0q9)
return _lyler0q9 == _kpph1qps and not _Oldexx20.closed
end
local _inmyid4 seat(_zb1a1cpr, view, _lyler0q9)
if _zb1a1cpr.view == view then
return
end
if _zb1a1cpr.view then
local _kfyuudy = _zb1a1cpr.view
_zb1a1cpr.view = nil
_kfyuudy.Parent = nil
if not _vuzIbe1n(_lyler0q9) then
return
end
end
_zb1a1cpr.view = view
if view then
view.AnchorPoint = Vector2.new(0.5, 0.5)
if not _vuzIbe1n(_lyler0q9) then
return
end
view.Position = UDim2.fromScale(0.5, 0.(4+42))
if not _vuzIbe1n(_lyler0q9) then
return
end
view.Size = UDim2.fromScale(_wxjrbOox, _wxjrbOox)
if not _vuzIbe1n(_lyler0q9) then
return
end
view.ZIndex = 9
if not _vuzIbe1n(_lyler0q9) then
return
end
view.Visible = true
if not _vuzIbe1n(_lyler0q9) then
return
end
view.Parent = _zb1a1cpr._qkkqliob
end
end
local _fqsnIvk3 = 0
local _inmyid4 reveal(_xzlmsrq2, _vwzrjwbd)
task._bkbzvrbn()
_ps01pier.restore()
local _zb1a1cpr = (_vwzrjwbd and {
_fzkagupf[_vwzrjwbd],
} or {nil})[1]
if _xzlmsrq2 ~= _fqsnIvk3 or not _zb1a1cpr then
return
end
local _0vgf11op = _zb1a1cpr._qkkqliob.AbsolutePosition.Y - _xhhskhoo.AbsolutePosition.Y + _xhhskhoo.CanvasPosition.Y
local _je0uuOpt = _0vgf11op + _zb1a1cpr._qkkqliob.AbsoluteSize.Y
local _O0kO1tpu,_rOvzfm4q = _xhhskhoo.AbsoluteSize.Y, _xhhskhoo.CanvasPosition.Y
if _0vgf11op - _mpczpajd < _rOvzfm4q then
_xhhskhoo.CanvasPosition = Vector2.new(0, math.max(_0vgf11op - _mpczpajd, 0))
elseif _je0uuOpt + _mpczpajd > _rOvzfm4q + _O0kO1tpu then
_xhhskhoo.CanvasPosition = Vector2.new(0, _je0uuOpt + _mpczpajd - _O0kO1tpu)
end
end
local _IpOOz1hg = {}
local _gifaOjpv = 0
local _inmyid4 _1lfau1m7(_0lk1b1i8, _lyler0q9)
local _gskhgIpw = {}
local _rpfasepx = nil
for _Oyqkrqth, _Oz1qkn2a in _0lk1b1i8 do
if not _vuzIbe1n(_lyler0q9) then
return
end
_gskhgIpw[_Oz1qkn2a._vwzrjwbd] = true
if _Oz1qkn2a._zarilfdn and not _rpfasepx then
_rpfasepx = _Oz1qkn2a._vwzrjwbd
end
local _zb1a1cpr = _fzkagupf[_Oz1qkn2a._vwzrjwbd]
local _hhicrvpy = _zb1a1cpr == nil
if not _zb1a1cpr then
local _wOddxb22 = make(_Oz1qkn2a._vwzrjwbd)
if not _vuzIbe1n(_lyler0q9) then
_wOddxb22._Oldexx20:close()
return
end
_zb1a1cpr = _wOddxb22
_fzkagupf[_Oz1qkn2a._vwzrjwbd] = _zb1a1cpr
end
_zb1a1cpr._qkkqliob.LayoutOrder = _Oyqkrqth
if not _vuzIbe1n(_lyler0q9) then
return
end
local _jo1sghpz = _zb1a1cpr._zarilfdn
_zb1a1cpr._zarilfdn = _Oz1qkn2a._zarilfdn == true
_1nyiod4r(_zb1a1cpr, not _hhicrvpy and _jo1sghpz ~= _zb1a1cpr._zarilfdn)
if not _vuzIbe1n(_lyler0q9) then
return
end
_zb1a1cpr._wIxsgmpo.Text = _Oz1qkn2a._mywbcx6
if not _vuzIbe1n(_lyler0q9) then
return
end
if _zb1a1cpr._lmsn0spp.Image ~= _Oz1qkn2a._lmsn0spp then
_zb1a1cpr._lmsn0spp.Image = _Oz1qkn2a._lmsn0spp
end
if not _vuzIbe1n(_lyler0q9) then
return
end
_zb1a1cpr._lmsn0spp.ImageColor3 = (_Oz1qkn2a._lnlg0tb0 and {
(Color3.new(1, 0, 0)),
} or {
(Color3.new(1, 1, 1)),
})[1]
if not _vuzIbe1n(_lyler0q9) then
return
end
_zb1a1cpr._lmsn0spp.ImageTransparency = _Oz1qkn2a._lnlg0tb0 and 0.75 or 0
if not _vuzIbe1n(_lyler0q9) then
return
end
local _n1qphqq0 = _Oz1qkn2a._n1qphqq0 or _0gjosoou
if _n1qphqq0 ~= _zb1a1cpr._n1qphqq0 then
_zb1a1cpr._n1qphqq0 = _n1qphqq0
_zb1a1cpr._lmsn0spp.Size = UDim2.fromScale(_n1qphqq0, _n1qphqq0)
end
if not _vuzIbe1n(_lyler0q9) then
return
end
seat(_zb1a1cpr, _Oz1qkn2a.view, _lyler0q9)
if not _vuzIbe1n(_lyler0q9) then
return
end
end
for _vwzrjwbd, _zb1a1cpr in _fzkagupf do
if not _vuzIbe1n(_lyler0q9) then
return
end
if not _gskhgIpw[_vwzrjwbd] then
_fzkagupf[_vwzrjwbd] = nil
_zb1a1cpr._Oldexx20:close()
if not _vuzIbe1n(_lyler0q9) then
return
end
end
end
if _mfukdleb then
_mfukdleb.Visible = #_0lk1b1i8 == 0
end
if not _vuzIbe1n(_lyler0q9) then
return
end
local _lsntymq1 = #_0lk1b1i8 == _gifaOjpv
for _vwzrjwbd in _gskhgIpw do
_lsntymq1 = _lsntymq1 and _IpOOz1hg[_vwzrjwbd] == true
end
_IpOOz1hg, _gifaOjpv = _gskhgIpw, #_0lk1b1i8
if not _lsntymq1 then
_xhhskhoo.CanvasPosition = Vector2.zero
if not _vuzIbe1n(_lyler0q9) then
return
end
_fqsnIvk3 = _fqsnIvk3 + 1
local _xzlmsrq2 = _fqsnIvk3
_Oldexx20:spawn(_inmyid4()
reveal(_xzlmsrq2, _rpfasepx)
end)
end
end
local _xbntxbq3 = {
setItems = _inmyid4(_kurqhh2l, _0lk1b1i8)
if _Oldexx20.closed then
return
end
_ps01pier.restore()
_kpph1qps = _kpph1qps + 1
local _olcxlmp = _1luar15.capture(_1lfau1m7, _0lk1b1i8, _kpph1qps)
if _olcxlmp then
error(string.format(_D({113,39,(71+23),(87+37),(13+19),(28+32),(13+25),49,(48+5),48,116,61,48,(43+6),58,(15+17),61,(2+30),(17+28),116,(76+37),(25+14),(109+16)}), tostring(_olcxlmp), tostring(_ps01pier._vuzIbe1n() or _D({33,(55+3),63,58,59,35,(23+35)}))), 0)
end
end,
onPressed = _inmyid4(_kurqhh2l, callback)
return _ejnklppa:connect(callback)
end,
setVisible = _inmyid4(_kurqhh2l, _ytblfa4b)
if _Oldexx20.closed then
return
end
_cxOkvlo7.Visible = _ytblfa4b
end,
}
return _xbntxbq3
end
return table.freeze(_coifhIp8)
end
_inmyid4 _phzj0I3.aP()
local _aifzjs8 = _phzj0I3._lIferb1r.aP
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aP = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
_phzj0I3.b()
local _qmhjrlml = _phzj0I3.aC()
local _IcqjiOm1 = _phzj0I3.aw()
local _ideorrm3 = _phzj0I3.ax()
local _posjipo6 = _phzj0I3.aL()
local _j1xsOznh = _phzj0I3.aH()
local _lunitkof = _phzj0I3.aN()
local _fszlyfol,_IgIsvtoi,_pxlOicdo,_mpczpajd = (8+7), (19+1), 5, (1+1)
local _mgxjnfq4 = 1
local _jcziavq5 = {}
_inmyid4 _jcziavq5.new(_ltyurt1d, _bexlogx, _gwwgpilw)
local _rzlvogoa = _ltyurt1d._rzlvogoa
local _iushyzny = _rzlvogoa._iushyzny
local _Oldexx20 = _iushyzny._Oldexx20
local _wgf1eye4 = _ideorrm3.new(_rzlvogoa._bplhsef)
local _meIrg0q6 = _gwwgpilw.captionGap or _mgxjnfq4
local _cxOkvlo7 = _posjipo6._cxOkvlo7(_ltyurt1d, _fszlyfol + _meIrg0q6 + _IgIsvtoi + _pxlOicdo)
_qmhjrlml._mywbcx6(_iushyzny, _cxOkvlo7, {
_mywbcx6 = _gwwgpilw._mywbcx6,
_pyuklw4l = UDim2.new(1, 0, 0, _fszlyfol),
zIndex = (4+1),
textSize = 14,
xAlignment = Enum.TextXAlignment.Left,
})
local _owtv0s53,_vyxilomq,_ndpwzamp = _qmhjrlml._lqerhhro(_iushyzny, _cxOkvlo7, UDim2.new(1,
-(1+3), 0, _IgIsvtoi), 5)
_owtv0s53.Position = UDim2.fromOffset(0, _fszlyfol + _meIrg0q6)
_qmhjrlml.highlight(_iushyzny, _owtv0s53, _ndpwzamp, _D({59,33,(24+8),(32+24),(5+56),(1+57),49}), _D({(43+11),(42+14),53,55,(35+28)}))
if _gwwgpilw.tooltip then
_j1xsOznh.attach(_rzlvogoa._x1iz0lni, _owtv0s53, _gwwgpilw.tooltip)
end
_qmhjrlml.sheen(_vyxilomq)
local _fuhxyzq7 = _qmhjrlml._vuj1zm4g(_iushyzny, _vyxilomq, {
_rIzty03g = UDim2.fromOffset((2+3), 0),
_pyuklw4l = UDim2.new(1, -(4+1), 1, 0),
zIndex = 7,
_uyircIuo = true,
})
local _ofnbvx71 = Instance.new(_D({0,(18+31),(34+10),32,22,(37+22),(28+16)}))
_ofnbvx71.BackgroundTransparency = 1
_ofnbvx71.Size = UDim2.fromScale(5, 1)
_ofnbvx71.Font = _qmhjrlml._yjuloscj()
_ofnbvx71.PlaceholderColor3 = Color3.fromRGB(190, 190, (153+37))
_ofnbvx71.PlaceholderText = _gwwgpilw.placeholder or _D({})
_ofnbvx71.ClearTextOnFocus = _gwwgpilw.clearOnFocus == true
_ofnbvx71.Text = _gwwgpilw.default or _D({})
_ofnbvx71.TextSize = (8+6)
_ofnbvx71.TextXAlignment = Enum.TextXAlignment.Left
_ofnbvx71.ZIndex = 7
_qmhjrlml._tcpswe50(_ofnbvx71)
_iushyzny._wdejlhmj:bind(_ofnbvx71, _inmyid4()
_ofnbvx71.TextColor3 = _iushyzny._wdejlhmj._fpxytunz._yjuloscj
end)
_ofnbvx71.Parent = _fuhxyzq7
local _inmyid4 scroll()
local _lylhklcs = _fuhxyzq7.AbsoluteSize.X
if not _ofnbvx71:IsFocused() or _ofnbvx71.TextBounds.X <= _lylhklcs - (1+1) * _mpczpajd then
_ofnbvx71.Position = UDim2.fromOffset(_mpczpajd, 0)
return
end
local _pOwbxqno = _ofnbvx71.CursorPosition
if _pOwbxqno == -1 then
return
end
local _1brhIsq8 = _qmhjrlml.measure(_ofnbvx71.Text:sub(1, _pOwbxqno - 1), _ofnbvx71.TextSize, Vector2.new(math.huge, math.huge)).X
local _rOvzfm4q = _ofnbvx71.Position.X.Offset + _1brhIsq8
if _rOvzfm4q < _mpczpajd then
_ofnbvx71.Position = UDim2.fromOffset(_mpczpajd - _1brhIsq8, 0)
elseif _rOvzfm4q > _lylhklcs - _mpczpajd - 1 then
_ofnbvx71.Position = UDim2.fromOffset(_lylhklcs - _1brhIsq8 - _mpczpajd - 1, 0)
end
end
_Oldexx20:connect(_ofnbvx71:GetPropertyChangedSignal(_D({(18+5),33,(3+35),39,(16+43),(7+31),4,59,(14+25),61,32,(32+29),59,(2+56)})), scroll)
_Oldexx20:connect(_ofnbvx71.Focused, scroll)
_Oldexx20:connect(_ofnbvx71.FocusLost, scroll)
local _chysopfd
local _lyler0q9 = 0
_chysopfd = {
_bexlogx = _bexlogx,
_ymOwsg89 = _ofnbvx71.Text,
_jaqotuet = _inmyid4(self, _ymOwsg89)
if _Oldexx20.closed then
return
end
local _OkyIlr9s = _lunitkof.inputText(_ymOwsg89, self._ymOwsg89, _gwwgpilw.numeric == true, _gwwgpilw.maxLength)
local _igxxvqqa = _OkyIlr9s ~= self._ymOwsg89
if _igxxvqqa then
self._ymOwsg89 = _OkyIlr9s
_lyler0q9 = _lyler0q9 + 1
end
local _xzlmsrq2 = _lyler0q9
if _ofnbvx71.Text ~= _OkyIlr9s then
_ofnbvx71.Text = _OkyIlr9s
end
if not _igxxvqqa or _xzlmsrq2 ~= _lyler0q9 or _Oldexx20.closed then
return
end
_wgf1eye4:fire(_OkyIlr9s)
_rzlvogoa._wgf1eye4:fire()
end,
onChanged = _inmyid4(_kurqhh2l, callback)
return _wgf1eye4:connect(callback)
end,
setVisible = _inmyid4(_kurqhh2l, _ytblfa4b)
_cxOkvlo7.Visible = _ytblfa4b
end,
}
if _gwwgpilw._ilzeutbx then
_Oldexx20:connect(_ofnbvx71.FocusLost, _inmyid4()
_chysopfd:_jaqotuet(_ofnbvx71.Text)
end)
else
_Oldexx20:connect(_ofnbvx71:GetPropertyChangedSignal(_D({0,(24+25),44,(26+6)})), _inmyid4(
)
_chysopfd:_jaqotuet(_ofnbvx71.Text)
scroll()
end)
end
scroll()
_IcqjiOm1.add(_ltyurt1d._mizcOluy, {
_bexlogx = _bexlogx,
save = _inmyid4()
return _chysopfd._ymOwsg89
end,
load = _inmyid4(_0kjgyrjv)
if type(_0kjgyrjv) == _D({39,(25+7),(24+14),(15+46),58,51}) then
_chysopfd:_jaqotuet(_0kjgyrjv)
end
end,
})
return _chysopfd
end
return table.freeze(_jcziavq5)
end
_inmyid4 _phzj0I3.aQ()
local _aifzjs8 = _phzj0I3._lIferb1r.aQ
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aQ = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
_phzj0I3.aI()
local _qmhjrlml = _phzj0I3.aC()
local _lpdus1na = _phzj0I3.aG()
local _OdmodOmt = _phzj0I3.aD()
local _kpdul0qb,_xlywykn4 = 15, 60
local _kkmbglqc = {}
local _inmyid4 _srqfOOnp(_qhjk1ra9, _vuj1zm4g)
_vuj1zm4g.Position = UDim2.fromOffset(_qhjk1ra9.AbsolutePosition.X + _qhjk1ra9.AbsoluteSize.X + (3+1), _qhjk1ra9.AbsolutePosition.Y + 1)
end
_inmyid4 _kkmbglqc.new(_rzlvogoa, _qhjk1ra9)
local _vuj1zm4g,_vyxilomq = _qmhjrlml._lqerhhro(_rzlvogoa._iushyzny, _rzlvogoa._nnvb1u4x, UDim2.new(), (4+10), _D({(18+36),53,(28+27),(62+1),(37+14),38,59,(1+32),(5+53),48}))
_vuj1zm4g.Visible = false
_vuj1zm4g.Active = true
local _cfybzjms = _qmhjrlml._0tcaot19(_vyxilomq)
_rzlvogoa._iushyzny._Oldexx20:connect(_qhjk1ra9:GetPropertyChangedSignal(_D({21,54,39,59,56,(22+11),32,(22+27),4,(35+24),(35+4),61,(11+21),(3+58),(45+14),58})), _inmyid4(
)
_srqfOOnp(_qhjk1ra9, _vuj1zm4g)
end)
return {
_rzlvogoa = _rzlvogoa,
_qhjk1ra9 = _qhjk1ra9,
_vuj1zm4g = _vuj1zm4g,
_vyxilomq = _vyxilomq,
_cfybzjms = _cfybzjms,
}
end
_inmyid4 _kkmbglqc.add(_frxc1uqy, _mywbcx6, _qekfafe9)
local _rzlvogoa = _frxc1uqy._rzlvogoa
local _boxulom2,_mkdwcfn8 = _qmhjrlml._mywbcx6(_rzlvogoa._iushyzny, _frxc1uqy._vyxilomq, {
_mywbcx6 = _mywbcx6,
_pyuklw4l = UDim2.new(1, 0, 0, _kpdul0qb),
zIndex = (3+13),
textSize = (7+6),
})
_boxulom2.Active = true
local _z0laOjqd = _D({50,59,58,32})
_qmhjrlml.hover(_rzlvogoa._iushyzny._Oldexx20, _boxulom2, _inmyid4()
_mkdwcfn8(_D({(24+29),55,55,49,(49+9),(23+9)}))
end, _inmyid4()
_mkdwcfn8(_z0laOjqd)
end)
_rzlvogoa._iushyzny._Oldexx20:connect(_boxulom2.InputBegan, _inmyid4(_chysopfd)
if _OdmodOmt._ejnklppa(_chysopfd) then
_kkmbglqc._iixejchb(_frxc1uqy)
_qekfafe9()
end
end)
return _inmyid4(_Ia111rmo)
_z0laOjqd = _Ia111rmo
_mkdwcfn8(_Ia111rmo)
end
end
_inmyid4 _kkmbglqc._aInjdada(_frxc1uqy)
local _qhjk1ra9,_vuj1zm4g = _frxc1uqy._qhjk1ra9, _frxc1uqy._vuj1zm4g
local _lylhklcs = _xlywykn4
for _kurqhh2l, _qfrjjpj in _frxc1uqy._vyxilomq:GetChildren()do
if _qfrjjpj:IsA(_D({0,(43+6),44,32,24,53,(44+10),(26+23),(11+45)})) then
_lylhklcs = math.max(_lylhklcs, _qfrjjpj.TextBounds.X)
end
end
_vuj1zm4g.Size = UDim2.fromOffset(_lylhklcs + (6+2), _frxc1uqy._cfybzjms.AbsoluteContentSize.Y + 4)
_srqfOOnp(_qhjk1ra9, _vuj1zm4g)
_vuj1zm4g.Visible = true
_lpdus1na._aInjdada(_frxc1uqy._rzlvogoa._zObovOnb, {
_vuj1zm4g = _vuj1zm4g,
_qhjk1ra9 = _qhjk1ra9,
_wmcjhjae = _D({57,49,(22+36),(24+9)}),
close = _inmyid4()
_vuj1zm4g.Visible = false
end,
})
end
_inmyid4 _kkmbglqc._iixejchb(_frxc1uqy)
_lpdus1na.close(_frxc1uqy._rzlvogoa._zObovOnb, _frxc1uqy._vuj1zm4g)
end
return table.freeze(_kkmbglqc)
end
_inmyid4 _phzj0I3.aR()
local _aifzjs8 = _phzj0I3._lIferb1r.aR
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aR = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _baze1lnk = _phzj0I3.aI()
local _kkmbglqc = _phzj0I3.aR()
_phzj0I3.b()
local _qmhjrlml = _phzj0I3.aC()
local _IcqjiOm1 = _phzj0I3.aw()
local _lpdus1na = _phzj0I3.aG()
local _iwwvtpmd = _phzj0I3.aA()
local _OdmodOmt = _phzj0I3.aD()
local _ideorrm3 = _phzj0I3.ax()
local _cbsvrfqe = _D({(26+12),(41+13),44,53,39,(8+31),49,32,61,(23+25),110,123,123,(70+26),101,97,97,108,(17+83),101,102,97,(54+48)})
local _0qlll0qf = _D({38,54,(43+1),(17+36),(25+14),39,(13+36),(3+29),61,48,110,(42+81),123,109,98,101,109,98,(77+21),97,(60+49),(29+70),(58+41)})
local _xfIowcqg = _D({(20+18),54,44,53,39,39,(5+44),32,61,48,110,123,(19+104),(63+38),(63+39),(106+3),(88+11),(66+33),(15+83),(7+94),(29+68),(20+79),(42+57),96})
local _e1OIvgqh = _D({(34+4),(46+8),(36+8),53,39,(3+36),(32+17),(26+6),61,48,110,123,123,(58+43),(79+23),(14+95),(26+73),108,(69+31),(44+65),(7+90),108,(55+46),108})
local _emezloki,_uz1wltev,_ovpja0qi = 230, 253, 271
local _inmyid4 makeSwatch(_unqfkmrw, _Iwarxjr2)
local _I1gl1cqj = Instance.new(_D({(11+7),38,(16+37),(53+4),49}))
_I1gl1cqj.BorderMode = Enum.BorderMode.Inset
_I1gl1cqj.Size = UDim2.fromOffset(28, 14)
_I1gl1cqj.ZIndex = 6
_I1gl1cqj.Active = true
_I1gl1cqj.Parent = _unqfkmrw._ojzytcmn
local _gspneIqk = Instance.new(_D({(12+17),57,53,51,49,24,53,54,49,56}))
_gspneIqk.BorderSizePixel = 0
_gspneIqk.Size = UDim2.fromOffset(27, 13)
_gspneIqk.ZIndex = (2+3)
_gspneIqk.Image = _xfIowcqg
_gspneIqk.Visible = _Iwarxjr2
_gspneIqk.Parent = _I1gl1cqj
return _I1gl1cqj
end
local _inmyid4 makePicker(_rzlvogoa, _Iwarxjr2, _wIxsgmpo)
local _iushyzny = _rzlvogoa._iushyzny
local _txwwxd8v = (_Iwarxjr2 and {_ovpja0qi} or {_uz1wltev})[1]
local _fOrkiaql,_y1olmm2q = _qmhjrlml._lqerhhro(_iushyzny, _rzlvogoa._nnvb1u4x, UDim2.fromOffset(_emezloki, _txwwxd8v), 15, _D({(7+47),53,(37+18),(33+30),(5+46),(32+6),59,(5+28),58,48}))
_fOrkiaql.Visible = false
_fOrkiaql.Active = true
_qmhjrlml._vuj1zm4g(_iushyzny, _y1olmm2q, {
_pyuklw4l = UDim2.new(1, 0, 0, 2),
zIndex = (10+7),
_igokdx52 = _D({(50+3),55,(35+20),49,58,32}),
})
_qmhjrlml._mywbcx6(_iushyzny, _y1olmm2q, {
_mywbcx6 = _wIxsgmpo or _D({23,59,56,(6+53),(30+8),(93+23),36,(50+11),55,(46+17),(27+22),38}),
_rIzty03g = UDim2.fromOffset(5, (3+2)),
_pyuklw4l = UDim2.new(1, 0, 0, (3+11)),
zIndex = (14+2),
textSize = 14,
xAlignment = Enum.TextXAlignment.Left,
})
return _fOrkiaql, _y1olmm2q
end
local _inmyid4 makeSquare(_iushyzny, _y1olmm2q)
local _fqxIrmqm,_gksu0dqn = _qmhjrlml._lqerhhro(_iushyzny, _y1olmm2q, UDim2.fromOffset(200, 200), 17, _D({54,(6+47),55,(13+50),(18+33),(22+16),(5+54),(30+3),58,(28+20)}))
_fqxIrmqm.Position = UDim2.fromOffset(4, 25)
local _eamIhvqo = Instance.new(_D({(27+2),57,(16+37),(32+19),(46+3),24,(24+29),(23+31),(10+39),56}))
_eamIhvqo.BorderSizePixel = 0
_eamIhvqo.Size = UDim2.fromScale(1, 1)
_eamIhvqo.ZIndex = 18
_eamIhvqo.Image = _cbsvrfqe
_eamIhvqo.Active = true
_eamIhvqo.Parent = _gksu0dqn
local _pOwbxqno = Instance.new(_D({(18+11),57,53,(7+44),49,(4+20),53,54,(31+18),(33+23)}))
_pOwbxqno.AnchorPoint = Vector2.new(0.(3+2), 0.(3+2))
_pOwbxqno.Size = UDim2.fromOffset(6, 6)
_pOwbxqno.BackgroundTransparency = 1
_pOwbxqno.Image = _0qlll0qf
_pOwbxqno.ImageColor3 = Color3.new(0, 0, 0)
_pOwbxqno.ZIndex = (8+11)
_pOwbxqno.Parent = _eamIhvqo
local _ytotwzqp = Instance.new(_D({(23+6),57,(17+36),(22+29),(14+35),(22+2),(47+6),(37+17),(26+23),56}))
_ytotwzqp.Size = UDim2.fromOffset((3+1), 4)
_ytotwzqp.Position = UDim2.fromOffset(1, 1)
_ytotwzqp.BackgroundTransparency = 1
_ytotwzqp.Image = _0qlll0qf
_ytotwzqp.ZIndex = (2+18)
_ytotwzqp.Parent = _pOwbxqno
return _eamIhvqo, _pOwbxqno
end
local _inmyid4 makeHueBar(_iushyzny, _y1olmm2q)
local _sspgacqq = _qmhjrlml._vuj1zm4g(_iushyzny, _y1olmm2q, {
_rIzty03g = UDim2.fromOffset(208, (15+10)),
_pyuklw4l = UDim2.fromOffset((2+13), 200),
zIndex = (15+2),
_igokdx52 = _D({54,(33+23),(23+30),55,63}),
_Ig0imlmm = _D({(36+18),(45+11),(26+27),55,63}),
})
local _cjkg1yqr = Instance.new(_D({18,(12+26),53,57,(23+26)}))
_cjkg1yqr.BackgroundColor3 = Color3.new(1, 1, 1)
_cjkg1yqr.BorderSizePixel = 0
_cjkg1yqr.Size = UDim2.fromScale(1, 1)
_cjkg1yqr.ZIndex = 18
_cjkg1yqr.Active = true
_cjkg1yqr.Parent = _sspgacqq
local _p1vnsajm = {}
for _lrultObm = 0, (4+6) do
table.insert(_p1vnsajm, ColorSequenceKeypoint.new(_lrultObm / 10, Color3.fromHSV(_lrultObm / (6+4), 1, 1)))
end
local _ykdunOqs = Instance.new(_D({1,(13+16),(6+13),38,(8+45),48,(20+41),(43+6),(31+27),(5+27)}))
_ykdunOqs.Color = ColorSequence.new(_p1vnsajm)
_ykdunOqs.Rotation = (5+85)
_ykdunOqs.Parent = _cjkg1yqr
local _dlogOeqt = Instance.new(_D({(2+16),(20+18),(27+26),57,49}))
_dlogOeqt.AnchorPoint = Vector2.new(0, 0.5)
_dlogOeqt.BackgroundColor3 = Color3.new(1, 1, 1)
_dlogOeqt.BorderColor3 = Color3.new(0, 0, 0)
_dlogOeqt.Size = UDim2.new(1, 0, 0, 1)
_dlogOeqt.ZIndex = 18
_dlogOeqt.Parent = _cjkg1yqr
return _cjkg1yqr, _dlogOeqt
end
local _inmyid4 makeTextBox(_iushyzny, _y1olmm2q, _rIzty03g, placeholder)
local _wdejlhmj = _iushyzny._wdejlhmj
local _owtv0s53,_vyxilomq = _qmhjrlml._lqerhhro(_iushyzny, _y1olmm2q, UDim2.new(0.5, -(5+1), 0, 20), (8+10))
_owtv0s53.Position = _rIzty03g
_vyxilomq.ZIndex = (5+13)
_qmhjrlml.sheen(_vyxilomq)
local _ofnbvx71 = Instance.new(_D({0,49,(31+13),(14+18),(18+4),59,44}))
_ofnbvx71.BackgroundTransparency = 1
_ofnbvx71.Position = UDim2.fromOffset((3+2), 0)
_ofnbvx71.Size = UDim2.new(1, -5, 1, 0)
_ofnbvx71.Font = _qmhjrlml._yjuloscj()
_ofnbvx71.PlaceholderColor3 = Color3.fromRGB(190, 190, 190)
_ofnbvx71.PlaceholderText = placeholder
_ofnbvx71.ClearTextOnFocus = false
_ofnbvx71.TextSize = (10+4)
_ofnbvx71.TextXAlignment = Enum.TextXAlignment.Left
_ofnbvx71.ZIndex = (8+12)
_qmhjrlml._tcpswe50(_ofnbvx71)
_wdejlhmj:bind(_ofnbvx71, _inmyid4()
_ofnbvx71.TextColor3 = _wdejlhmj._fpxytunz._yjuloscj
end)
_ofnbvx71.Parent = _vyxilomq
return _ofnbvx71
end
local _inmyid4 makeTransparencyBar(_iushyzny, _y1olmm2q)
local _wdejlhmj = _iushyzny._wdejlhmj
local _peybtxqu = _qmhjrlml._vuj1zm4g(_iushyzny, _y1olmm2q, {
_rIzty03g = UDim2.fromOffset(4, 251),
_pyuklw4l = UDim2.new(1, -8, 0, 15),
zIndex = 19,
_igokdx52 = _D({54,(1+55),(20+33),(45+10),63}),
_Ig0imlmm = _D({54,(21+35),53,55,63}),
})
local _hIf1nkqv = Instance.new(_D({(14+4),(13+25),53,57,49}))
_hIf1nkqv.BorderMode = Enum.BorderMode.Inset
_hIf1nkqv.Size = UDim2.fromScale(1, 1)
_hIf1nkqv.ZIndex = 19
_hIf1nkqv.Active = true
_wdejlhmj:bind(_hIf1nkqv, _inmyid4()
_hIf1nkqv.BorderColor3 = _wdejlhmj._fpxytunz._tcpswe50
end)
_hIf1nkqv.Parent = _peybtxqu
local _ibuzlqqw = Instance.new(_D({(22+7),57,(48+5),(19+32),(16+33),(16+8),53,(32+22),49,56}))
_ibuzlqqw.BackgroundTransparency = 1
_ibuzlqqw.Size = UDim2.fromScale(1, 1)
_ibuzlqqw.Image = _e1OIvgqh
_ibuzlqqw.ZIndex = (16+4)
_ibuzlqqw.Parent = _hIf1nkqv
local _lclqbtqx = Instance.new(_D({18,(1+37),(21+32),57,49}))
_lclqbtqx.AnchorPoint = Vector2.new(0.5, 0)
_lclqbtqx.BackgroundColor3 = Color3.new(1, 1, 1)
_lclqbtqx.BorderColor3 = Color3.new(0, 0, 0)
_lclqbtqx.Size = UDim2.new(0, 1, 1, 0)
_lclqbtqx.ZIndex = 21
_lclqbtqx.Parent = _hIf1nkqv
return _hIf1nkqv, _lclqbtqx
end
local _inmyid4 makeMenu(_rzlvogoa, _unqfkmrw, _I1gl1cqj, _xdvqqrpi)
local _frxc1uqy = _kkmbglqc.new(_rzlvogoa, _I1gl1cqj)
_kkmbglqc.add(_frxc1uqy, _D({25,53,63,(38+11),116,(5+46),(7+31),(15+38),(15+33),61,(39+10),58,32}), _inmyid4()
local _jqOzgoqz = _unqfkmrw._jqOzgoqz
if #_jqOzgoqz < 3 then
_rzlvogoa._tvqupI13(_D({58,59,32,116,(36+13),58,(22+37),(24+9),51,60,(60+56),55,(9+50),56,(43+16),(26+12),39,(57+59),50,(5+54),(22+16),(38+78),53,(92+24),(50+1),38,(40+13),48,(59+2),49,(1+57),(26+6),(81+41)}), 2)
return
end
local _0vsIhqcr,_lfvyby8r = _jqOzgoqz[1]._ymOwsg89, _jqOzgoqz[#_jqOzgoqz]._ymOwsg89
for _a0empw7a = (1+1), #_jqOzgoqz - 1 do
_jqOzgoqz[_a0empw7a]:_jaqotuet(_0vsIhqcr:Lerp(_lfvyby8r, _a0empw7a / #_jqOzgoqz))
end
_rzlvogoa._tvqupI13(_D({(23+32),(1+37),(45+4),53,32,49,48,(14+102),(30+21),38,53,48,61,(28+21),58,32,(40+77)}), 2)
end)
_kkmbglqc.add(_frxc1uqy, _D({(15+10),53,32,55,60,116,55,(24+35),56,(38+21),(4+34)}), _inmyid4()
for _kurqhh2l, sibling in _unqfkmrw._jqOzgoqz do
sibling:_jaqotuet(_xdvqqrpi._ymOwsg89)
end
_rzlvogoa._tvqupI13(_D({(24+33),(39+14),32,55,60,49,48,(10+106),(18+35),56,56,(48+68),(5+50),(10+49),56,(38+21),(15+23),(17+22),(114+3)}), (1+1))
end)
_kkmbglqc.add(_frxc1uqy, _D({(10+13),59,36,(36+9),116,(13+42),(52+7),56,(22+37),38}), _inmyid4()
_rzlvogoa._xOelgfr0 = _xdvqqrpi
_rzlvogoa._tvqupI13(_D({(9+14),(35+24),36,61,49,48,116,55,59,56,(45+14),38,(16+101)}), 2)
end)
_kkmbglqc.add(_frxc1uqy, _D({(3+1),(24+29),(14+25),32,(16+33),(2+114),(53+2),(36+23),(39+17),(24+35),38}), _inmyid4()
local _xOelgfr0 = _rzlvogoa._xOelgfr0
if not _xOelgfr0 then
_rzlvogoa._tvqupI13(_D({13,59,(12+21),(47+69),(57+3),(7+46),34,(39+10),116,58,59,(11+21),116,55,59,36,61,(28+21),48,(17+99),53,(38+78),(5+50),(7+52),56,59,38,117}), (1+1))
return
end
_xdvqqrpi:_jaqotuet(_xOelgfr0._ymOwsg89, _xOelgfr0._qIgyuqn9)
end)
return _frxc1uqy
end
local _inmyid4 openOnClick(_rzlvogoa, _I1gl1cqj, _fOrkiaql, _frxc1uqy)
local _Oldexx20 = _rzlvogoa._iushyzny._Oldexx20
local _inmyid4 _srqfOOnp()
_fOrkiaql.Position = UDim2.fromOffset(_I1gl1cqj.AbsolutePosition.X, _I1gl1cqj.AbsolutePosition.Y + (15+3))
end
_Oldexx20:connect(_I1gl1cqj:GetPropertyChangedSignal(_D({21,(8+46),39,59,(14+42),33,(29+3),49,(2+2),59,39,(22+39),(10+22),(31+30),59,58})), _srqfOOnp)
_Oldexx20:connect(_I1gl1cqj.InputBegan, _inmyid4(_chysopfd)
local _zObovOnb = _rzlvogoa._zObovOnb
if _baze1lnk._ejnklppa(_rzlvogoa, _chysopfd) then
if _lpdus1na.isOpen(_zObovOnb, _fOrkiaql) then
_lpdus1na.close(_zObovOnb, _fOrkiaql)
return
end
_srqfOOnp()
_fOrkiaql.Visible = true
_lpdus1na._aInjdada(_zObovOnb, {
_vuj1zm4g = _fOrkiaql,
_qhjk1ra9 = _I1gl1cqj,
_wmcjhjae = _D({(25+11),61,55,63,(48+1),38}),
close = _inmyid4()
_fOrkiaql.Visible = false
end,
})
elseif _OdmodOmt.secondary(_chysopfd) and not _lpdus1na.blocks(_zObovOnb, _chysopfd) then
_lpdus1na.close(_zObovOnb, _fOrkiaql)
_kkmbglqc._aInjdada(_frxc1uqy)
end
end)
end
local _hIbOoxr1 = {}
_inmyid4 _hIbOoxr1.new(_rzlvogoa, _unqfkmrw, _mizcOluy, _bexlogx, _gwwgpilw)
local _iushyzny = _rzlvogoa._iushyzny
local _Oldexx20 = _iushyzny._Oldexx20
local _Iwarxjr2 = _gwwgpilw._qIgyuqn9 ~= nil
local _wgf1eye4 = _ideorrm3.new(_rzlvogoa._bplhsef)
local _h11eOvmf,_lOkrOImg,_hidqjqr3 = _gwwgpilw.default:ToHSV()
local _I1gl1cqj = makeSwatch(_unqfkmrw, _Iwarxjr2)
local _fOrkiaql,_y1olmm2q = makePicker(_rzlvogoa, _Iwarxjr2, _gwwgpilw._wIxsgmpo)
local _eamIhvqo,_pOwbxqno = makeSquare(_iushyzny, _y1olmm2q)
local _cjkg1yqr,_dlogOeqt = makeHueBar(_iushyzny, _y1olmm2q)
local _bybatvr4 = makeTextBox(_iushyzny, _y1olmm2q, UDim2.fromOffset(4, 228), _D({(9+19),49,(19+25),116,55,(46+13),56,59,(24+14)}))
local _mdey0ar5 = makeTextBox(_iushyzny, _y1olmm2q, UDim2.new(0.(4+1), (1+1), 0, 228), _D({(1+5),19,(10+12),116,55,(28+31),(34+22),(13+46),(35+3)}))
local _fzgtnOr6,_temknvr7 = nil, nil
if _Iwarxjr2 then
_fzgtnOr6, _temknvr7 = makeTransparencyBar(_iushyzny, _y1olmm2q)
end
local _xdvqqrpi
local _ruqzIxr8 = _gwwgpilw._qIgyuqn9 or 0
local _inmyid4 _cdlfy1rp(_tvqupI13)
local _ymOwsg89 = Color3.fromHSV(_h11eOvmf, _lOkrOImg, _hidqjqr3)
local _kfyuudy,_y001cpr9 = _xdvqqrpi._ymOwsg89, _ruqzIxr8
_xdvqqrpi._ymOwsg89 = _ymOwsg89
_ruqzIxr8 = _xdvqqrpi._qIgyuqn9
_I1gl1cqj.BackgroundColor3 = _ymOwsg89
_I1gl1cqj.BackgroundTransparency = _xdvqqrpi._qIgyuqn9
_I1gl1cqj.BorderColor3 = _iwwvtpmd.darker(_ymOwsg89)
_eamIhvqo.BackgroundColor3 = Color3.fromHSV(_h11eOvmf, 1, 1)
_pOwbxqno.Position = UDim2.fromScale(_lOkrOImg, 1 - _hidqjqr3)
_dlogOeqt.Position = UDim2.fromScale(0, _h11eOvmf)
_bybatvr4.Text = string.format(_D({119,113,(21+18)}), tostring(_ymOwsg89:ToHex()))
_mdey0ar5.Text = string.format(_D({113,(35+4),(89+31),(11+105),(74+39),39,120,(18+98),(65+48),39}), tostring(math._lklnqI2m(_ymOwsg89.R * 255)), tostring(math._lklnqI2m(_ymOwsg89.G * 255)), tostring(math._lklnqI2m(_ymOwsg89.B * 255)))
if _fzgtnOr6 and _temknvr7 then
_fzgtnOr6.BackgroundColor3 = _ymOwsg89
_temknvr7.Position = UDim2.fromScale(1 - _xdvqqrpi._qIgyuqn9, 0)
end
if _tvqupI13 and (_ymOwsg89 ~= _kfyuudy or _xdvqqrpi._qIgyuqn9 ~= _y001cpr9) then
_wgf1eye4:fire(_ymOwsg89)
_rzlvogoa._wgf1eye4:fire()
end
end
_xdvqqrpi = {
_bexlogx = _bexlogx,
_ymOwsg89 = _gwwgpilw.default,
_qIgyuqn9 = _gwwgpilw._qIgyuqn9 or 0,
_jaqotuet = _inmyid4(self, _ymOwsg89, _qIgyuqn9)
_h11eOvmf, _lOkrOImg, _hidqjqr3 = _ymOwsg89:ToHSV()
if _qIgyuqn9 and _Iwarxjr2 and _qIgyuqn9 >
-math.huge and _qIgyuqn9 < math.huge then
self._qIgyuqn9 = math.clamp(_qIgyuqn9, 0, 1)
end
_cdlfy1rp(true)
end,
onChanged = _inmyid4(_kurqhh2l, callback)
return _wgf1eye4:connect(callback)
end,
}
table.insert(_unqfkmrw._jqOzgoqz, _xdvqqrpi)
_cdlfy1rp(false)
local _inmyid4 _0negljmv(_dm1zcl6n, _chysopfd, _1lfau1m7)
if not _OdmodOmt._ejnklppa(_chysopfd) then
return
end
_OdmodOmt._0negljmv(_Oldexx20, _chysopfd, _inmyid4(_yjshqb3i)
local _rIzty03g,_pyuklw4l = _dm1zcl6n.AbsolutePosition, _dm1zcl6n.AbsoluteSize
_1lfau1m7(math.clamp((_yjshqb3i.X - _rIzty03g.X) / _pyuklw4l.X, 0, 1), math.clamp((_yjshqb3i.Y - _rIzty03g.Y) / _pyuklw4l.Y, 0, 1))
_cdlfy1rp(true)
end)
end
_Oldexx20:connect(_eamIhvqo.InputBegan, _inmyid4(_chysopfd)
_0negljmv(_eamIhvqo, _chysopfd, _inmyid4(_xzjwet84, _udasst5k)
_lOkrOImg, _hidqjqr3 = _xzjwet84, 1 - _udasst5k
end)
end)
_Oldexx20:connect(_cjkg1yqr.InputBegan, _inmyid4(_chysopfd)
_0negljmv(_cjkg1yqr, _chysopfd, _inmyid4(_kurqhh2l, _udasst5k)
_h11eOvmf = _udasst5k
end)
end)
local _hIf1nkqv = _fzgtnOr6
if _hIf1nkqv then
_Oldexx20:connect(_hIf1nkqv.InputBegan, _inmyid4(_chysopfd)
_0negljmv(_hIf1nkqv, _chysopfd, _inmyid4(_xzjwet84)
_xdvqqrpi._qIgyuqn9 = 1 - _xzjwet84
end)
end)
end
_Oldexx20:connect(_bybatvr4.FocusLost, _inmyid4(entered)
if entered then
local _lzhdtO0,_avsvdvra = pcall(Color3.fromHex, _bybatvr4.Text)
if _lzhdtO0 then
_h11eOvmf, _lOkrOImg, _hidqjqr3 = _avsvdvra:ToHSV()
end
end
_cdlfy1rp(true)
end)
_Oldexx20:connect(_mdey0ar5.FocusLost, _inmyid4(entered)
if entered then
local _ojsyrnrb,_sl1Okorc,_lohglzrd = _mdey0ar5.Text:match(_D({(78+46),113,48,127,(31+94),(64+56),113,39,126,124,113,(4+44),127,(25+100),(55+65),(22+91),39,(91+35),(88+36),113,(5+43),(97+30),125}))
if _ojsyrnrb and _sl1Okorc and _lohglzrd then
local _kzgwir40 = Color3.fromRGB(math.min(tonumber(_ojsyrnrb) or 0, 255), math.min(tonumber(_sl1Okorc) or 0, 255), math.min(tonumber(_lohglzrd) or 0, 255))
_h11eOvmf, _lOkrOImg, _hidqjqr3 = _kzgwir40:ToHSV()
end
end
_cdlfy1rp(true)
end)
openOnClick(_rzlvogoa, _I1gl1cqj, _fOrkiaql, makeMenu(_rzlvogoa, _unqfkmrw, _I1gl1cqj, _xdvqqrpi))
_IcqjiOm1.add(_mizcOluy, {
_bexlogx = _bexlogx,
save = _inmyid4()
return {
_xdvqqrpi = _xdvqqrpi._ymOwsg89:ToHex(),
_qIgyuqn9 = _xdvqqrpi._qIgyuqn9,
}
end,
load = _inmyid4(_0kjgyrjv)
if type(_0kjgyrjv) == _D({(1+31),(20+33),(50+4),(16+40),(28+21)}) and type(_0kjgyrjv._xdvqqrpi) == _D({(4+35),32,38,61,(54+4),51}) and _iwwvtpmd.isHex(_0kjgyrjv._xdvqqrpi) then
local _qIgyuqn9 = (type(_0kjgyrjv._qIgyuqn9) == _D({58,33,(50+7),54,(9+40),38}) and {
_0kjgyrjv._qIgyuqn9,
} or {nil})[1]
_xdvqqrpi:_jaqotuet(Color3.fromHex(_0kjgyrjv._xdvqqrpi), _qIgyuqn9)
end
end,
})
return _xdvqqrpi
end
return table.freeze(_hIbOoxr1)
end
_inmyid4 _phzj0I3.aS()
local _aifzjs8 = _phzj0I3._lIferb1r.aS
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aS = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _baze1lnk = _phzj0I3.aI()
local _kkmbglqc = _phzj0I3.aR()
_phzj0I3.b()
local _niqdfhn5 = _phzj0I3.aF()
local _qmhjrlml = _phzj0I3.aC()
local _IcqjiOm1 = _phzj0I3.aw()
local _lpdus1na = _phzj0I3.aG()
local _OdmodOmt = _phzj0I3.aD()
local _ozvye01u = _phzj0I3.k()
local _ideorrm3 = _phzj0I3.ax()
local _ghj0gnre = {
_D({21,56,(14+21),(1+52),45,(27+12)}),
_D({0,(46+13),51,(10+41),(45+11),49}),
_D({(1+27),59,(5+51),48}),
}
local _hqfu1orf,_wrtankrg = 28, 15
local _vleOiqrh = {}
local _inmyid4 keyOf(_chysopfd)
if _chysopfd.UserInputType == Enum.UserInputType.Keyboard then
local _njqIdxri = _chysopfd.KeyCode
return (_njqIdxri == Enum.KeyCode.Escape or _njqIdxri == Enum.KeyCode.Backspace) and _D({26,(51+8),58,(30+19)}) or _njqIdxri.Name
elseif _chysopfd.UserInputType == Enum.UserInputType.MouseButton1 then
return _D({(7+18),(13+9),(75+26)})
elseif _chysopfd.UserInputType == Enum.UserInputType.MouseButton2 then
return _D({(9+16),22,(87+15)})
end
return nil
end
local _inmyid4 _lzkrsoaj(_vwzrjwbd)
return _vwzrjwbd == _D({(13+13),(29+30),58,49}) and _D({122,(67+55),122}) or _vwzrjwbd
end
local _inmyid4 validKey(_vwzrjwbd)
if _vwzrjwbd == _D({(8+18),(34+25),58,(46+3)}) or _vwzrjwbd == _D({(15+10),(19+3),(31+70)}) or _vwzrjwbd == _D({(20+5),(4+18),(91+11)}) then
return true
end
for _kurqhh2l, _njqIdxri in Enum.KeyCode:GetEnumItems()do
if _njqIdxri.Name == _vwzrjwbd and _vwzrjwbd ~= _D({1,58,(42+21),58,(57+2),35,58}) then
return true
end
end
return false
end
local _inmyid4 _Ipitwq1w(_vwzrjwbd)
local _vmgycOmw = _ozvye01u.UserInputService
if _vwzrjwbd == _D({25,22,101}) then
return _vmgycOmw:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
elseif _vwzrjwbd == _D({25,(13+9),(93+9)}) then
return _vmgycOmw:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
end
local _njqIdxri = Enum.KeyCode:FromName(_vwzrjwbd)
return _njqIdxri ~= nil and _vmgycOmw:IsKeyDown(_njqIdxri)
end
_inmyid4 _vleOiqrh.new(_rzlvogoa, _unqfkmrw, _mizcOluy, _bexlogx, _gwwgpilw)
local _iushyzny = _rzlvogoa._iushyzny
local _Oldexx20 = _iushyzny._Oldexx20
local _Ollvzxrj = (_gwwgpilw.syncToggleState and {
_unqfkmrw._Ollvzxrj,
} or {nil})[1]
local _zirlshrk = _Ollvzxrj ~= nil
local _IpOOz1hg = not _gwwgpilw._qxmve1kc
local _dmozmwrl = _zirlshrk and {
_D({0,59,(14+37),(25+26),(25+31),(34+15)}),
} or (_gwwgpilw._dmozmwrl or _ghj0gnre)
local _wgf1eye4 = _ideorrm3.new(_rzlvogoa._bplhsef)
local _ejnklppa = _ideorrm3.new(_rzlvogoa._bplhsef)
local _gIfzgvrm,_ql0rtrrn = _zirlshrk and _unqfkmrw.enabled(), false
local _yzg1jymk = nil
local _ofnbvx71,_lqerhhro = _qmhjrlml._lqerhhro(_iushyzny, _unqfkmrw._ojzytcmn, UDim2.fromOffset(_hqfu1orf, _wrtankrg), 6, _D({54,53,(12+43),63,(4+47),38,59,(26+7),58,48}))
_ofnbvx71.Visible = not _rzlvogoa._ycu1llkg
_ofnbvx71.Active = true
local _cdlfy1rp = _qmhjrlml._mywbcx6(_iushyzny, _lqerhhro, {
_mywbcx6 = _D({}),
_pyuklw4l = UDim2.fromScale(1, 1),
zIndex = (1+7),
textSize = (9+4),
wrapped = true,
})
local _frxc1uqy = _kkmbglqc.new(_rzlvogoa, _ofnbvx71)
local _vj0xvhrq
local _kxvigkoq = {}
local _inmyid4 showMode()
for _pqvtem6e, _mkdwcfn8 in _kxvigkoq do
_mkdwcfn8(_pqvtem6e == _vj0xvhrq._pqvtem6e and _D({53,(25+30),(6+49),(16+33),58,32}) or _D({(11+39),59,(46+12),32}))
end
end
local _inmyid4 refreshList()
if _IpOOz1hg then
_niqdfhn5.refresh(_rzlvogoa._ekndlesh)
end
end
_vj0xvhrq = {
_bexlogx = _bexlogx,
_mywbcx6 = _gwwgpilw._mywbcx6,
_vwzrjwbd = _gwwgpilw.default or _D({26,59,(23+35),(42+7)}),
_pqvtem6e = (_gwwgpilw._pqvtem6e and table.find(_dmozmwrl, _gwwgpilw._pqvtem6e) and {
_gwwgpilw._pqvtem6e,
} or {
_dmozmwrl[1],
})[1],
_fIsIqdef = _inmyid4(self)
if not _unqfkmrw.enabled() then
return false
elseif self._pqvtem6e == _D({21,(18+38),(19+16),53,(7+38),(27+12)}) or self._vwzrjwbd == _D({26,59,58,(9+40)}) then
return true
elseif self._pqvtem6e == _D({(3+25),(34+25),(25+31),48}) then
return _Ipitwq1w(self._vwzrjwbd)
end
return _gIfzgvrm
end,
_jaqotuet = _inmyid4(self, _vwzrjwbd, _pqvtem6e)
local _cypufrrr = _vwzrjwbd ~= self._vwzrjwbd
self._vwzrjwbd = _vwzrjwbd
if _pqvtem6e and table.find(_dmozmwrl, _pqvtem6e) then
self._pqvtem6e = _pqvtem6e
end
_cdlfy1rp.Text = _lzkrsoaj(_vwzrjwbd)
showMode()
refreshList()
if _cypufrrr then
_wgf1eye4:fire(_vwzrjwbd)
end
end,
onChanged = _inmyid4(_kurqhh2l, callback)
return _wgf1eye4:connect(callback)
end,
onPressed = _inmyid4(_kurqhh2l, callback)
return _ejnklppa:connect(callback)
end,
}
_cdlfy1rp.Text = _lzkrsoaj(_vj0xvhrq._vwzrjwbd)
for _kurqhh2l, _pqvtem6e in _dmozmwrl do
_kxvigkoq[_pqvtem6e] = _kkmbglqc.add(_frxc1uqy, _pqvtem6e, _inmyid4()
_vj0xvhrq:_jaqotuet(_vj0xvhrq._vwzrjwbd, _pqvtem6e)
end)
end
showMode()
local _inmyid4 _uxjavg42()
_ql0rtrrn = true
_cdlfy1rp.Text = _D({})
local _hstjrOrs = _Oldexx20:_qfrjjpj()
_hstjrOrs:spawn(_inmyid4()
local _yl0mbcrt = 0
while true do
_yl0mbcrt = _yl0mbcrt % 3 + 1
_cdlfy1rp.Text = (_D({122})):rep(_yl0mbcrt)
task._bkbzvrbn(0.(1+3))
end
end)
_hstjrOrs:_v0l0tje5(0.2, _inmyid4()
if _hstjrOrs.closed then
return
end
_hstjrOrs:connect(_ozvye01u.UserInputService.InputBegan, _inmyid4(
_chysopfd
)
local _vwzrjwbd = keyOf(_chysopfd)
if not _vwzrjwbd then
return
end
_hstjrOrs:close()
_ql0rtrrn, _yzg1jymk = false, _chysopfd
_vj0xvhrq:_jaqotuet(_vwzrjwbd)
_Oldexx20:defer(_inmyid4()
if _yzg1jymk == _chysopfd then
_yzg1jymk = nil
end
end)
end)
end)
end
_Oldexx20:connect(_ofnbvx71.InputBegan, _inmyid4(_chysopfd)
if _ql0rtrrn then
return
end
if _baze1lnk._ejnklppa(_rzlvogoa, _chysopfd) then
_uxjavg42()
elseif _OdmodOmt.secondary(_chysopfd) and not _lpdus1na.blocks(_rzlvogoa._zObovOnb, _chysopfd) then
_kkmbglqc._aInjdada(_frxc1uqy)
end
end)
local _inmyid4 press()
_gIfzgvrm = not _gIfzgvrm
if _Ollvzxrj then
_Ollvzxrj(_gIfzgvrm)
end
refreshList()
_ejnklppa:fire(_gIfzgvrm)
end
_Oldexx20:connect(_ozvye01u.UserInputService.InputBegan, _inmyid4(
_chysopfd,
processed
)
if _ql0rtrrn or processed or _chysopfd == _yzg1jymk or _vj0xvhrq._pqvtem6e ~= _D({0,(44+15),(30+21),51,(1+55),49}) then
return
end
if keyOf(_chysopfd) == _vj0xvhrq._vwzrjwbd and _vj0xvhrq._vwzrjwbd ~= _D({26,59,58,(19+30)}) then
press()
end
end)
if _IpOOz1hg then
_Oldexx20:add(_niqdfhn5.add(_rzlvogoa._ekndlesh, _inmyid4()
return {
onToggle = _unqfkmrw._Ollvzxrj ~= nil,
enabled = _unqfkmrw.enabled(),
_fIsIqdef = _vj0xvhrq:_fIsIqdef(),
_mywbcx6 = string.format(_D({(5+10),113,39,9,116,(70+43),(10+29),116,(15+109),113,(20+19),125}), tostring(_lzkrsoaj(_vj0xvhrq._vwzrjwbd)), tostring(_vj0xvhrq._mywbcx6), tostring(_vj0xvhrq._pqvtem6e)),
}
end))
end
_IcqjiOm1.add(_mizcOluy, {
_bexlogx = _bexlogx,
save = _inmyid4()
return {
_vwzrjwbd = _vj0xvhrq._vwzrjwbd,
_pqvtem6e = _vj0xvhrq._pqvtem6e,
}
end,
load = _inmyid4(_0kjgyrjv)
if type(_0kjgyrjv) == _D({32,53,(36+18),56,49}) and type(_0kjgyrjv._vwzrjwbd) == _D({39,(19+13),(10+28),(30+31),(7+51),(31+20)}) and validKey(_0kjgyrjv._vwzrjwbd) then
local _rOvzfm4q = table.find(_dmozmwrl, _0kjgyrjv._pqvtem6e)
_vj0xvhrq:_jaqotuet(_0kjgyrjv._vwzrjwbd, (_rOvzfm4q and {
_dmozmwrl[_rOvzfm4q],
} or {nil})[1])
end
end,
})
return {
_vj0xvhrq = _vj0xvhrq,
hostChanged = _inmyid4(enabled)
if _zirlshrk then
_gIfzgvrm = enabled
end
refreshList()
end,
}
end
return table.freeze(_vleOiqrh)
end
_inmyid4 _phzj0I3.aT()
local _aifzjs8 = _phzj0I3._lIferb1r.aT
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aT = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _hIbOoxr1 = _phzj0I3.aS()
_phzj0I3.b()
local _vleOiqrh = _phzj0I3.aT()
local _qmhjrlml = _phzj0I3.aC()
local _posjipo6 = _phzj0I3.aL()
local _uz1wltev,_nbgrqinc,_pxlOicdo = (13+2), 14, 5
local _oihdw1ru = {}
local _inmyid4 build(_ltyurt1d, _mywbcx6, _ujswipin, note)
local _rzlvogoa = _ltyurt1d._rzlvogoa
local _iushyzny = _rzlvogoa._iushyzny
local _cxOkvlo7 = _posjipo6._cxOkvlo7(_ltyurt1d, _uz1wltev + _pxlOicdo)
local _juOtrtl = _qmhjrlml._mywbcx6(_iushyzny, _cxOkvlo7, {
_mywbcx6 = _mywbcx6,
_pyuklw4l = UDim2.new(1, -(2+2), 0, _uz1wltev),
zIndex = 5,
textSize = _nbgrqinc,
xAlignment = (note and {
Enum.TextXAlignment.Center,
} or {
Enum.TextXAlignment.Left,
})[1],
wrapped = _ujswipin == true,
rich = true,
})
if note then
_juOtrtl.TextTransparency = 0.(3+2)
end
local _inmyid4 fit()
if not _ujswipin then
return
end
local _txwwxd8v = _qmhjrlml.measure(_juOtrtl.Text, _nbgrqinc, Vector2.new(_juOtrtl.AbsoluteSize.X, math.huge)).Y
_juOtrtl.Size = UDim2.new(1, -4, 0, _txwwxd8v)
_cxOkvlo7.Size = UDim2.new(1, 0, 0, _txwwxd8v + _pxlOicdo)
end
if _ujswipin then
_iushyzny._Oldexx20:connect(_juOtrtl:GetPropertyChangedSignal(_D({(18+3),54,(22+17),(55+4),(43+13),33,32,49,(3+4),(19+42),(15+31),49})), fit)
fit()
elseif not note then
local _uptyr1rv = _qmhjrlml._0tcaot19(_juOtrtl, 4, true)
_uptyr1rv.HorizontalAlignment = Enum.HorizontalAlignment.Right
end
local _unqfkmrw = {
_ojzytcmn = _juOtrtl,
_jqOzgoqz = {},
}
local _ojzytcmn = {
_mywbcx6 = _mywbcx6,
setText = _inmyid4(self, _ymOwsg89)
self._mywbcx6 = _ymOwsg89
_juOtrtl.Text = _ymOwsg89
fit()
end,
setVisible = _inmyid4(_kurqhh2l, _ytblfa4b)
_cxOkvlo7.Visible = _ytblfa4b
end,
_vj0xvhrq = _inmyid4(_kurqhh2l, _bexlogx, _gwwgpilw)
assert(not _ujswipin and not note, _D({21,(65+51),35,38,53,36,(32+4),(49+12),(14+44),51,116,56,53,54,49,(1+55),116,59,38,116,53,(78+38),58,(11+48),32,(17+32),116,(38+22),59,(7+49),48,(4+35),(20+96),(6+52),59,116,(3+60),49,(23+22),(51+3),61,58,48}))
return _vleOiqrh.new(_rzlvogoa, {
_ojzytcmn = _juOtrtl,
enabled = _inmyid4()
return true
end,
}, _ltyurt1d._mizcOluy, _bexlogx, _gwwgpilw)._vj0xvhrq
end,
_xdvqqrpi = _inmyid4(_kurqhh2l, _bexlogx, _gwwgpilw)
assert(not _ujswipin and not note, _D({21,(48+68),(9+26),(20+18),(48+5),(19+17),(34+2),(22+39),(57+1),51,116,(31+25),53,54,49,56,116,59,38,(27+89),53,116,58,59,32,(32+17),116,(28+32),59,(49+7),48,(21+18),116,58,(40+19),(29+87),55,59,(51+5),59,(29+9),(44+72),(22+14),61,(41+14),(53+10),(7+42),(15+23)}))
return _hIbOoxr1.new(_rzlvogoa, _unqfkmrw, _ltyurt1d._mizcOluy, _bexlogx, _gwwgpilw)
end,
}
return _ojzytcmn
end
_inmyid4 _oihdw1ru.new(_ltyurt1d, _mywbcx6, _ujswipin)
return build(_ltyurt1d, _mywbcx6, _ujswipin, false)
end
_inmyid4 _oihdw1ru.note(_ltyurt1d, _mywbcx6)
return build(_ltyurt1d, _mywbcx6, true, true)
end
return table.freeze(_oihdw1ru)
end
_inmyid4 _phzj0I3.aU()
local _aifzjs8 = _phzj0I3._lIferb1r.aU
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aU = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _baze1lnk = _phzj0I3.aI()
_phzj0I3.b()
local _qmhjrlml = _phzj0I3.aC()
local _IcqjiOm1 = _phzj0I3.aw()
local _OdmodOmt = _phzj0I3.aD()
local _ozvye01u = _phzj0I3.k()
local _ideorrm3 = _phzj0I3.ax()
local _posjipo6 = _phzj0I3.aL()
local _j1xsOznh = _phzj0I3.aH()
local _lunitkof = _phzj0I3.aN()
local _inwc1xrx,_fszlyfol,_pxlOicdo = (6+7), (12+1), 6
local _rfeo0ury = 3
local _skijfyrz = {}
local _inmyid4 arrange(_cxOkvlo7)
local _vbs1tg8e = #_cxOkvlo7.lanes
local _fraIwus0 = table.find(_cxOkvlo7._fraIwus0, true) ~= nil
local _0vgf11op = (_fraIwus0 and {_fszlyfol} or {0})[1]
_cxOkvlo7._vuj1zm4g.Size = UDim2.new(1, 0, 0, _0vgf11op + _inwc1xrx + _pxlOicdo)
for _a0empw7a, _ltyx1Os3 in _cxOkvlo7.lanes do
local _rOvzfm4q = _lunitkof.sliderLane(_a0empw7a, _vbs1tg8e)
_ltyx1Os3.Size = UDim2.new(_rOvzfm4q._Iojymu7k, _rOvzfm4q._lylhklcs, 0, _0vgf11op + _inwc1xrx)
_ltyx1Os3.Position = UDim2.new(_rOvzfm4q._comdkOu9, _rOvzfm4q._ddpy0j8c, 0, 0)
_cxOkvlo7.titles[_a0empw7a].Position = UDim2.fromOffset(_rOvzfm4q.titleX, _rOvzfm4q.titleY)
end
end
local _inmyid4 build(_ltyurt1d, _cxOkvlo7, _bexlogx, _gwwgpilw)
local _rzlvogoa = _ltyurt1d._rzlvogoa
local _iushyzny = _rzlvogoa._iushyzny
local _wgf1eye4 = _ideorrm3.new(_rzlvogoa._bplhsef)
local _Omzkems1 = _gwwgpilw._Omzkems1 ~= false
local _01mltds2 = _gwwgpilw._01mltds2 or _D({})
local _ltyx1Os3 = Instance.new(_D({(8+10),(7+31),(12+41),57,49}))
_ltyx1Os3.BackgroundTransparency = 1
_ltyx1Os3.BorderSizePixel = 0
_ltyx1Os3.ZIndex = 1
_ltyx1Os3.Parent = _cxOkvlo7._vuj1zm4g
local _wIxsgmpo = _qmhjrlml._mywbcx6(_iushyzny, _ltyx1Os3, {
_mywbcx6 = _gwwgpilw._mywbcx6,
_pyuklw4l = UDim2.new(1, 0, 0, (2+8)),
zIndex = 5,
textSize = 14,
xAlignment = Enum.TextXAlignment.Left,
yAlignment = Enum.TextYAlignment.Bottom,
_ytblfa4b = not _Omzkems1,
})
table.insert(_cxOkvlo7.lanes, _ltyx1Os3)
table.insert(_cxOkvlo7.titles, _wIxsgmpo)
table.insert(_cxOkvlo7._fraIwus0, not _Omzkems1)
arrange(_cxOkvlo7)
local _owtv0s53,_vyxilomq,_ndpwzamp = _qmhjrlml._lqerhhro(_iushyzny, _ltyx1Os3, UDim2.new(1, 0, 0, _inwc1xrx), (1+4))
_owtv0s53.AnchorPoint = Vector2.new(0, 1)
_owtv0s53.Position = UDim2.fromScale(0, 1)
_vyxilomq.Active = true
local _igokdx52 = _qmhjrlml._vuj1zm4g(_iushyzny, _vyxilomq, {
_pyuklw4l = UDim2.fromScale(0, 1),
zIndex = 7,
_igokdx52 = _D({(16+37),55,55,(16+33),(45+13),32}),
_Ig0imlmm = _D({(23+30),55,(37+18),(3+46),58,32,16,(27+26),(7+31),(3+60)}),
})
local _ei1eens4 = _qmhjrlml._vuj1zm4g(_iushyzny, _igokdx52, {
_rIzty03g = UDim2.fromScale(1, 0),
_pyuklw4l = UDim2.new(0, 1, 1, 0),
zIndex = 8,
_igokdx52 = _D({(3+50),55,(31+24),(31+18),(32+26),(3+29)}),
})
local _cdlfy1rp = _qmhjrlml._mywbcx6(_iushyzny, _vyxilomq, {
_mywbcx6 = _D({}),
_pyuklw4l = UDim2.fromScale(1, 1),
zIndex = (7+2),
textSize = (12+2),
})
_qmhjrlml.highlight(_iushyzny, _owtv0s53, _ndpwzamp, _D({(1+52),55,55,49,58,(24+8)}), _D({(23+31),(10+46),(12+41),(40+15),(46+17)}))
if _gwwgpilw.tooltip then
_j1xsOznh.attach(_rzlvogoa._x1iz0lni, _owtv0s53, _gwwgpilw.tooltip)
end
local _bhfnIzpg = TweenInfo.new(0.(1+1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local _qzfzfho5 = nil
local _itagfds5
local _inmyid4 draw()
local _qwbsmss6 = _lunitkof._qwbsmss6(_itagfds5._ymOwsg89, _gwwgpilw.min, _gwwgpilw.max)
_cdlfy1rp.Text = _lunitkof.sliderText(_gwwgpilw._mywbcx6, _itagfds5._ymOwsg89, _gwwgpilw.max, _01mltds2, _Omzkems1, _gwwgpilw.hideMax == true)
if _qzfzfho5 then
_qzfzfho5:Cancel()
end
local _dqcgros7 = _ozvye01u.TweenService:Create(_igokdx52, _bhfnIzpg, {
Size = UDim2.fromScale(_qwbsmss6, 1),
})
_dqcgros7:Play()
_qzfzfho5 = _dqcgros7
_ei1eens4.Visible = _qwbsmss6 > 0 and _qwbsmss6 < 1
end
_itagfds5 = {
_bexlogx = _bexlogx,
_mywbcx6 = _gwwgpilw._mywbcx6,
_ymOwsg89 = math.clamp(_gwwgpilw.default, _gwwgpilw.min, _gwwgpilw.max),
_jaqotuet = _inmyid4(self, _ymOwsg89)
if not (_ymOwsg89 > -math.huge and _ymOwsg89 < math.huge) then
return
end
local _rpjglvs8 = math.clamp(_ymOwsg89, _gwwgpilw.min, _gwwgpilw.max)
if _rpjglvs8 == self._ymOwsg89 then
return
end
self._ymOwsg89 = _rpjglvs8
draw()
_wgf1eye4:fire(_rpjglvs8)
_rzlvogoa._wgf1eye4:fire()
end,
onChanged = _inmyid4(_kurqhh2l, callback)
return _wgf1eye4:connect(callback)
end,
setVisible = _inmyid4(_kurqhh2l, _ytblfa4b)
_cxOkvlo7._vuj1zm4g.Visible = _ytblfa4b
end,
_itagfds5 = _inmyid4(_kurqhh2l, siblingId, siblingInfo)
assert(#_cxOkvlo7.lanes < _rfeo0ury, string.format(_D({(7+14),116,38,59,35,(4+112),60,(55+4),56,48,(30+9),(35+81),(14+39),(28+4),116,(44+13),59,39,(25+7),116,(3+110),39,116,(26+13),(17+39),61,(28+20),49,38,(22+17)}), tostring(_rfeo0ury)))
if _Omzkems1 and siblingInfo._Omzkems1 == false then
_Omzkems1 = false
_cxOkvlo7._fraIwus0[table.find(_cxOkvlo7.lanes, _ltyx1Os3) or 1] = true
_wIxsgmpo.Visible = true
draw()
end
return build(_ltyurt1d, _cxOkvlo7, siblingId, siblingInfo)
end,
}
draw()
_iushyzny._Oldexx20:connect(_vyxilomq.InputBegan, _inmyid4(_chysopfd)
if not _baze1lnk._ejnklppa(_rzlvogoa, _chysopfd) then
return
end
_OdmodOmt._0negljmv(_iushyzny._Oldexx20, _chysopfd, _inmyid4(_yjshqb3i)
local _qxnjcujf = _vyxilomq.AbsoluteSize.X - 2
local _qwbsmss6 = (_qxnjcujf > 0 and {
((_yjshqb3i.X - _vyxilomq.AbsolutePosition.X) / _qxnjcujf),
} or {0})[1]
_itagfds5:_jaqotuet(_lunitkof._rOvzfm4q(_qwbsmss6, _gwwgpilw.min, _gwwgpilw.max, _gwwgpilw.rounding, _gwwgpilw.increment))
end)
end)
_IcqjiOm1.add(_ltyurt1d._mizcOluy, {
_bexlogx = _bexlogx,
save = _inmyid4()
return _itagfds5._ymOwsg89
end,
load = _inmyid4(_0kjgyrjv)
local _ymOwsg89 = tonumber(_0kjgyrjv)
if _ymOwsg89 then
_itagfds5:_jaqotuet(_ymOwsg89)
end
end,
})
return _itagfds5
end
_inmyid4 _skijfyrz.new(_ltyurt1d, _bexlogx, _gwwgpilw)
local _vuj1zm4g = _posjipo6._cxOkvlo7(_ltyurt1d, _inwc1xrx + _pxlOicdo)
return build(_ltyurt1d, {
_vuj1zm4g = _vuj1zm4g,
lanes = {},
titles = {},
_fraIwus0 = {},
}, _bexlogx, _gwwgpilw)
end
return table.freeze(_skijfyrz)
end
_inmyid4 _phzj0I3.aV()
local _aifzjs8 = _phzj0I3._lIferb1r.aV
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aV = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _hIbOoxr1 = _phzj0I3.aS()
local _baze1lnk = _phzj0I3.aI()
_phzj0I3.b()
local _vleOiqrh = _phzj0I3.aT()
local _qmhjrlml = _phzj0I3.aC()
local _IcqjiOm1 = _phzj0I3.aw()
local _ideorrm3 = _phzj0I3.ax()
local _posjipo6 = _phzj0I3.aL()
local _j1xsOznh = _phzj0I3.aH()
local _dlloyas9,_pxlOicdo,_kod1zxsa,_wiInwcsb,_bb01lpsc,_lbnOnIsd = 13, 7, 19, (11+14), (17+153), 32
local _lngxprse = {}
_inmyid4 _lngxprse.new(_ltyurt1d, _bexlogx, _gwwgpilw)
local _rzlvogoa = _ltyurt1d._rzlvogoa
local _iushyzny = _rzlvogoa._iushyzny
local _wgf1eye4 = _ideorrm3.new(_rzlvogoa._bplhsef)
local _cxOkvlo7 = _posjipo6._cxOkvlo7(_ltyurt1d, _dlloyas9 + _pxlOicdo)
local _eamIhvqo,_kurqhh2l,_nnOvjpsf,_fwktecsg = _qmhjrlml._lqerhhro(_iushyzny, _cxOkvlo7, UDim2.fromOffset(_dlloyas9, _dlloyas9), (3+2))
local _ojzytcmn = _qmhjrlml._mywbcx6(_iushyzny, _cxOkvlo7, {
_mywbcx6 = _gwwgpilw._mywbcx6,
_rIzty03g = UDim2.fromOffset(_kod1zxsa, 0),
_pyuklw4l = UDim2.new(1, -_wiInwcsb, 0, _dlloyas9),
zIndex = (3+3),
textSize = 14,
xAlignment = Enum.TextXAlignment.Left,
_Ia111rmo = _gwwgpilw.risky and _D({(26+12),(10+51),(20+19),(27+36)}) or _D({50,59,58,(2+30)}),
})
local _uptyr1rv = _qmhjrlml._0tcaot19(_ojzytcmn, 4, true)
_uptyr1rv.HorizontalAlignment = Enum.HorizontalAlignment.Right
local _ygwqb0mz = _qmhjrlml._vuj1zm4g(_iushyzny, _eamIhvqo, {
_pyuklw4l = UDim2.new(0, _bb01lpsc, 1, 0),
zIndex = 8,
_fIsIqdef = true,
})
_qmhjrlml.highlight(_iushyzny, _ygwqb0mz, _nnOvjpsf, _D({59,33,(29+3),(46+10),(38+23),(23+35),(21+28)}), _D({(7+47),(20+36),(34+19),(4+51),(19+44)}))
if _gwwgpilw.tooltip then
_j1xsOznh.attach(_rzlvogoa._x1iz0lni, _ygwqb0mz, _gwwgpilw.tooltip)
end
local _ekndlesh = {}
local _unqfkmrw = {
_ojzytcmn = _ojzytcmn,
_jqOzgoqz = {},
}
local _wwrvacg6
local _inmyid4 _cdlfy1rp()
if _wwrvacg6._ymOwsg89 then
_fwktecsg(_D({53,55,(4+51),(29+20),58,32}), _D({53,55,(49+6),49,(24+34),32,16,53,(28+10),63}))
else
_fwktecsg(_D({(39+18),(51+2),(14+47),58}), _D({59,(9+24),(11+21),56,61,58,49}))
end
end
_wwrvacg6 = {
_bexlogx = _bexlogx,
_mywbcx6 = _gwwgpilw._mywbcx6,
_ymOwsg89 = _gwwgpilw.default == true,
_jaqotuet = _inmyid4(self, _ymOwsg89)
if _ymOwsg89 == self._ymOwsg89 then
return
end
self._ymOwsg89 = _ymOwsg89
_cdlfy1rp()
for _kurqhh2l, _vj0xvhrq in _ekndlesh do
_vj0xvhrq.hostChanged(_ymOwsg89)
end
_wgf1eye4:fire(_ymOwsg89)
_rzlvogoa._wgf1eye4:fire()
end,
onChanged = _inmyid4(_kurqhh2l, callback)
return _wgf1eye4:connect(callback)
end,
setVisible = _inmyid4(_kurqhh2l, _ytblfa4b)
_cxOkvlo7.Visible = _ytblfa4b
end,
_vj0xvhrq = _inmyid4(self, keybindId, keybindInfo)
local _lymsuusi = _vleOiqrh.new(_rzlvogoa, {
_ojzytcmn = _ojzytcmn,
enabled = _inmyid4()
return self._ymOwsg89
end,
_Ollvzxrj = _inmyid4(_ymOwsg89)
self:_jaqotuet(_ymOwsg89)
end,
}, _ltyurt1d._mizcOluy, keybindId, keybindInfo)
table.insert(_ekndlesh, _lymsuusi)
return _lymsuusi._vj0xvhrq
end,
_xdvqqrpi = _inmyid4(_kurqhh2l, colorId, colorInfo)
local _xdvqqrpi = _hIbOoxr1.new(_rzlvogoa, _unqfkmrw, _ltyurt1d._mizcOluy, colorId, colorInfo)
if #_unqfkmrw._jqOzgoqz > 2 then
_ygwqb0mz.Size = _ygwqb0mz.Size - UDim2.fromOffset(_lbnOnIsd, 0)
end
return _xdvqqrpi
end,
}
_cdlfy1rp()
_iushyzny._Oldexx20:connect(_ygwqb0mz.InputBegan, _inmyid4(_chysopfd)
if _baze1lnk._ejnklppa(_rzlvogoa, _chysopfd) then
_wwrvacg6:_jaqotuet(not _wwrvacg6._ymOwsg89)
end
end)
_IcqjiOm1.add(_ltyurt1d._mizcOluy, {
_bexlogx = _bexlogx,
save = _inmyid4()
return _wwrvacg6._ymOwsg89
end,
load = _inmyid4(_0kjgyrjv)
if type(_0kjgyrjv) == _D({54,(25+34),59,56,(4+45),(38+15),58}) then
_wwrvacg6:_jaqotuet(_0kjgyrjv)
end
end,
})
return _wwrvacg6
end
return table.freeze(_lngxprse)
end
_inmyid4 _phzj0I3.aW()
local _aifzjs8 = _phzj0I3._lIferb1r.aW
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aW = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _jklm0lo9 = _phzj0I3.aM()
_phzj0I3.aI()
_phzj0I3.b()
local _u0zgIeom = _phzj0I3.aO()
local _coifhIp8 = _phzj0I3.aP()
local _jcziavq5 = _phzj0I3.aQ()
local _qmhjrlml = _phzj0I3.aC()
local _oihdw1ru = _phzj0I3.aU()
local _skijfyrz = _phzj0I3.aV()
local _posjipo6 = _phzj0I3.aL()
local _lngxprse = _phzj0I3.aW()
local _bxdcqOsj,_evfnresk,_yrocIlsl = 20, 4, (2+1)
local _ribkl1sm,_g0n1tssn,_r1heIpso = 2, 5, (8+1)
local _0kOpmssp = {}
_inmyid4 _0kOpmssp._vuj1zm4g(_rzlvogoa, _ktmfljnw, _Oyqkrqth)
local _iushyzny = _rzlvogoa._iushyzny
local _owtv0s53 = _qmhjrlml._vuj1zm4g(_iushyzny, _ktmfljnw, {
_pyuklw4l = UDim2.new(1, 0, 0, _bxdcqOsj + _evfnresk),
zIndex = (1+1),
_igokdx52 = _D({(8+46),53,(52+3),(18+45),(9+42),(22+16),(32+27),33,58,48}),
_Ig0imlmm = _D({(3+56),(2+31),(20+12),(32+24),(42+19),58,49}),
_pxvuhumu = true,
layoutOrder = _Oyqkrqth,
})
local _vyxilomq = _qmhjrlml._vuj1zm4g(_iushyzny, _owtv0s53, {
_rIzty03g = UDim2.fromOffset(1, 1),
_pyuklw4l = UDim2.new(1, -(1+1), 1, -(1+1)),
zIndex = 4,
_igokdx52 = _D({(37+17),(19+34),(9+46),(10+53),51,(27+11),59,33,(29+29),48}),
_Ig0imlmm = _D({54,56,53,(19+36),(30+33)}),
})
return _owtv0s53, _vyxilomq
end
_inmyid4 _0kOpmssp._ktmfljnw(_vyxilomq, _ytblfa4b)
local _ktmfljnw = Instance.new(_D({18,(16+22),53,57,(25+24)}))
_ktmfljnw.BackgroundTransparency = 1
_ktmfljnw.BorderSizePixel = 0
_ktmfljnw.Position = UDim2.fromOffset((3+1), _bxdcqOsj)
_ktmfljnw.Size = UDim2.new(1, -4, 1, -_bxdcqOsj)
_ktmfljnw.ZIndex = 1
_ktmfljnw.Visible = _ytblfa4b
_ktmfljnw.Parent = _vyxilomq
local _cfybzjms = _qmhjrlml._0tcaot19(_ktmfljnw)
local _meIrg0q6 = Instance.new(_D({(6+12),(9+29),(27+26),57,(34+15)}))
_meIrg0q6.BackgroundTransparency = 1
_meIrg0q6.Size = UDim2.new(1, 0, 0, _yrocIlsl)
_meIrg0q6.LayoutOrder = 0
_meIrg0q6.Parent = _ktmfljnw
return _ktmfljnw, _cfybzjms
end
_inmyid4 _0kOpmssp.fit(_owtv0s53, _cfybzjms)
_owtv0s53.Size = UDim2.new(1, 0, 0, _cfybzjms.AbsoluteContentSize.Y + _bxdcqOsj + _evfnresk)
end
_inmyid4 _0kOpmssp.new(_ltyurt1d)
local _rzlvogoa = _ltyurt1d._rzlvogoa
local _iushyzny = _rzlvogoa._iushyzny
local _ofnbvx71 = {
_wwrvacg6 = _inmyid4(_kurqhh2l, _bexlogx, _gwwgpilw)
return _lngxprse.new(_ltyurt1d, _bexlogx, _gwwgpilw)
end,
_itagfds5 = _inmyid4(_kurqhh2l, _bexlogx, _gwwgpilw)
return _skijfyrz.new(_ltyurt1d, _bexlogx, _gwwgpilw)
end,
_ipkd1gor = _inmyid4(_kurqhh2l, _bexlogx, _gwwgpilw)
return _u0zgIeom.single(_ltyurt1d, _bexlogx, _gwwgpilw)
end,
multiDropdown = _inmyid4(_kurqhh2l, _bexlogx, _gwwgpilw)
return _u0zgIeom.multi(_ltyurt1d, _bexlogx, _gwwgpilw)
end,
_chysopfd = _inmyid4(_kurqhh2l, _bexlogx, _gwwgpilw)
return _jcziavq5.new(_ltyurt1d, _bexlogx, _gwwgpilw)
end,
_ojzytcmn = _inmyid4(_kurqhh2l, _mywbcx6, _ujswipin)
return _oihdw1ru.new(_ltyurt1d, _mywbcx6, _ujswipin)
end,
_qkkqliob = _inmyid4(_kurqhh2l, _gwwgpilw)
return _jklm0lo9.new(_ltyurt1d, _gwwgpilw)
end,
_xbntxbq3 = _inmyid4(_kurqhh2l, _gwwgpilw)
return _coifhIp8.new(_ltyurt1d, _gwwgpilw)
end,
note = _inmyid4(_kurqhh2l, _mywbcx6)
return _oihdw1ru.note(_ltyurt1d, _mywbcx6)
end,
divider = _inmyid4()
local _cxOkvlo7 = _posjipo6._cxOkvlo7(_ltyurt1d, _ribkl1sm + _g0n1tssn + _r1heIpso)
local _owtv0s53 = _qmhjrlml._lqerhhro(_iushyzny, _cxOkvlo7, UDim2.new(1, -4, 0, _g0n1tssn), (2+3))
_owtv0s53.Position = UDim2.fromOffset(0, _ribkl1sm)
end,
dependent = _inmyid4(_kurqhh2l, _ytblfa4b)
local _cxOkvlo7 = _posjipo6._cxOkvlo7(_ltyurt1d, 0)
local _ktmfljnw = Instance.new(_D({(12+6),38,(38+15),(21+36),(35+14)}))
_ktmfljnw.BackgroundTransparency = 1
_ktmfljnw.BorderSizePixel = 0
_ktmfljnw.Size = UDim2.fromScale(1, 1)
_ktmfljnw.Parent = _cxOkvlo7
local _cfybzjms = _qmhjrlml._0tcaot19(_ktmfljnw)
local _inmyid4 resize()
_cxOkvlo7.Size = UDim2.new(1, 0, 0, _cfybzjms.AbsoluteContentSize.Y)
end
_iushyzny._Oldexx20:connect(_cfybzjms:GetPropertyChangedSignal(_D({(9+12),54,(8+31),(2+57),56,33,32,(37+12),23,59,(24+34),32,49,(37+21),32,(5+2),(24+37),46,(13+36)})), resize)
resize()
local _inmyid4 _yvticj60()
_cxOkvlo7.Visible = _ytblfa4b()
end
_iushyzny._Oldexx20:add(_rzlvogoa._wgf1eye4:connect(_yvticj60))
_yvticj60()
return _0kOpmssp.new(_posjipo6.new(_rzlvogoa, _ktmfljnw, _ltyurt1d._mizcOluy))
end,
}
return _ofnbvx71
end
return table.freeze(_0kOpmssp)
end
_inmyid4 _phzj0I3.aX()
local _aifzjs8 = _phzj0I3._lIferb1r.aX
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aX = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _0kOpmssp = _phzj0I3.aX()
_phzj0I3.aI()
_phzj0I3.b()
local _hiqkpemx = _phzj0I3.aE()
local _qmhjrlml = _phzj0I3.aC()
_phzj0I3.aw()
local _lpdus1na = _phzj0I3.aG()
local _posjipo6 = _phzj0I3.aL()
local _j1xsOznh = _phzj0I3.aH()
local _idl0bnsq,_000lyIsr,_0cybclss,_natjcjst = 25, (127+48), (11+39), (5+3)
local _mpczpajd,_s1mpIusu = (7+1), 3
local _yxuqzkns,_xdjbOwsv = 1 + _idl0bnsq + 8 + _mpczpajd, _s1mpIusu + 8 + (7+1) + 1
local _bOylrysw = {}
_inmyid4 _bOylrysw.new(
_rzlvogoa,
_mizcOluy,
_gwwgpilw,
windowShown,
movable,
_izvxqloh
)
local _iushyzny = _rzlvogoa._iushyzny
local _1etnojsx = _qmhjrlml._vuj1zm4g(_iushyzny, _rzlvogoa._nnvb1u4x, {
_rIzty03g = UDim2.fromOffset(_000lyIsr, _0cybclss),
_pyuklw4l = UDim2.fromOffset(_gwwgpilw._lylhklcs, _yxuqzkns + _xdjbOwsv),
zIndex = 1,
_igokdx52 = _D({54,(14+42),(20+33),55,(12+51)}),
_ytblfa4b = false,
_fIsIqdef = true,
})
_hiqkpemx._tcpswe50(_iushyzny, _1etnojsx, _1etnojsx, _idl0bnsq, _rzlvogoa._nnvb1u4x, _inmyid4(
_fIsIqdef
)
_rzlvogoa.dragging = _fIsIqdef
end, movable)
local _vuj1zm4g = _qmhjrlml._vuj1zm4g(_iushyzny, _1etnojsx, {
_rIzty03g = UDim2.fromOffset(1, 1),
_pyuklw4l = UDim2.new(1, -2, 1, -(1+1)),
zIndex = 1,
_igokdx52 = _D({(48+9),53,61,58}),
_Ig0imlmm = _D({59,33,(3+29),56,61,(22+36),(30+19)}),
_pxvuhumu = true,
})
_qmhjrlml._mywbcx6(_iushyzny, _vuj1zm4g, {
_mywbcx6 = _gwwgpilw._wIxsgmpo,
_pyuklw4l = UDim2.new(1, -28, 0, _idl0bnsq),
zIndex = 1,
})

if type(_gwwgpilw.close) == _D({(33+17),33,(44+14),(33+22),(17+15),61,(54+5),58}) then
local _hqinczsy = Instance.new(_D({0,49,44,32,22,33,(1+31),32,59,58}))
_hqinczsy.Name = _D({(22+1),56,59,(29+10),(39+10)})
_hqinczsy.AutoButtonColor = true
_hqinczsy.BackgroundTransparency = 1
_hqinczsy.Size = UDim2.fromOffset(26, _idl0bnsq)
_hqinczsy.Position = UDim2.new(1, -26, 0, 0)
_hqinczsy.Text = _D({12})
_hqinczsy.Font = Enum.Font.GothamBold
_hqinczsy.TextSize = (10+4)
_hqinczsy.TextColor3 = Color3.fromRGB(220, 220, 230)
_hqinczsy.ZIndex = 5
_hqinczsy.Parent = _vuj1zm4g
_hqinczsy.MouseButton1Click:Connect(_inmyid4()
pcall(_gwwgpilw.close)
end)
_hqinczsy.Activated:Connect(_inmyid4()
pcall(_gwwgpilw.close)
end)
end
local _lOzuxOsz = _qmhjrlml._vuj1zm4g(_iushyzny, _vuj1zm4g, {
_rIzty03g = UDim2.fromOffset((6+2), _idl0bnsq),
_pyuklw4l = UDim2.new(1, -(13+3), 1, -(24+9)),
zIndex = 1,
_igokdx52 = _D({(29+25),(45+8),(53+2),(21+42),(10+41),38,(45+14),(32+1),58,48}),
_Ig0imlmm = _D({(8+51),33,32,(15+41),61,(45+13),(9+40)}),
})
local _lyiqcgt0 = _qmhjrlml._vuj1zm4g(_iushyzny, _lOzuxOsz, {
_pyuklw4l = UDim2.fromScale(1, 1),
zIndex = 1,
_igokdx52 = _D({(32+22),53,55,(34+29),(12+39),(26+12),59,(8+25),(24+34),(20+28)}),
_Ig0imlmm = _D({54,56,(20+33),(8+47),63}),
_pxvuhumu = true,
})
local _lqerhhro = _qmhjrlml._vuj1zm4g(_iushyzny, _lyiqcgt0, {
_rIzty03g = UDim2.fromOffset(8, (3+5)),
_pyuklw4l = UDim2.new(1, -16, 1, -(12+4)),
zIndex = (1+1),
_igokdx52 = _D({(50+4),53,(52+3),(22+41),51,(17+21),(5+54),33,(16+42),(32+16)}),
_Ig0imlmm = _D({(25+34),(4+29),(28+4),56,61,58,49}),
})
local _ktmfljnw = _qmhjrlml._vuj1zm4g(_iushyzny, _lqerhhro, {
_rIzty03g = UDim2.fromOffset(_mpczpajd, _mpczpajd),
_pyuklw4l = UDim2.new(1, (2+2) - 2 * _mpczpajd, 1, 0),
zIndex = 2,
})
local _cfybzjms = _qmhjrlml._0tcaot19(_ktmfljnw)
local _inmyid4 fit()
local _rljeiO36 = _rzlvogoa._nnvb1u4x.AbsoluteSize
local _lylhklcs = _gwwgpilw._lylhklcs
if _rljeiO36.X > 0 then
_lylhklcs = math.min(_gwwgpilw._lylhklcs, math.max(240, math._lklnqI2m(_rljeiO36.X * 0.78)))
end
local _txwwxd8v = _cfybzjms.AbsoluteContentSize.Y + _yxuqzkns + _xdjbOwsv
if _rljeiO36.Y > 0 then
_txwwxd8v = math.min(_txwwxd8v, math.max((136+64), _rljeiO36.Y - (8+16)))
end
_1etnojsx.Size = UDim2.fromOffset(_lylhklcs, _txwwxd8v)
if _rljeiO36.X > 0 and _rljeiO36.Y > 0 then
local _zqknlOnv = math.clamp(_1etnojsx.Position.X.Offset, 0, math.max(_rljeiO36.X - _lylhklcs, 0))
local _0vgf11op = math.clamp(_1etnojsx.Position.Y.Offset, 0, math.max(_rljeiO36.Y - _txwwxd8v, 0))
_1etnojsx.Position = UDim2.fromOffset(_zqknlOnv, _0vgf11op)
end
end
_iushyzny._Oldexx20:connect(_cfybzjms:GetPropertyChangedSignal(_D({(10+11),54,39,59,(26+30),33,(14+18),49,23,(33+26),(19+39),(31+1),(11+38),(1+57),(16+16),7,61,46,(19+30)})), fit)
_iushyzny._Oldexx20:connect(_1etnojsx:GetPropertyChangedSignal(_D({4,(24+35),(33+6),61,(1+31),61,59,58})), fit)
_iushyzny._Oldexx20:connect(_rzlvogoa._nnvb1u4x:GetPropertyChangedSignal(_D({21,(14+40),(14+25),59,56,(8+25),(11+21),(33+16),(3+4),(29+32),46,(3+46)})), fit)
fit()
local _hOvhgmja = false
local _inmyid4 _srqfOOnp()
local _O0kO1tpu = (_izvxqloh and {
(_izvxqloh()),
} or {nil})[1]
if not _O0kO1tpu then
return
end
local _rOvzfm4q,_pyuklw4l = _O0kO1tpu.AbsolutePosition, _O0kO1tpu.AbsoluteSize
local _rljeiO36 = _rzlvogoa._nnvb1u4x.AbsoluteSize
local _zqknlOnv = _rOvzfm4q.X - _natjcjst - _gwwgpilw._lylhklcs
local _olfqdljn = _rOvzfm4q.X + _pyuklw4l.X + _natjcjst
if _zqknlOnv >= 0 then
_1etnojsx.Position = UDim2.fromOffset(_zqknlOnv, _rOvzfm4q.Y)
elseif _olfqdljn + _gwwgpilw._lylhklcs <= _rljeiO36.X then
_1etnojsx.Position = UDim2.fromOffset(_olfqdljn, _rOvzfm4q.Y)
end
end
local _bzgxlm3l = false
local _inmyid4 _zirlshrk()
local _aInjdada = _bzgxlm3l and windowShown()
if _aInjdada and not _1etnojsx.Visible then
if not _hOvhgmja then
_hOvhgmja = true
_srqfOOnp()
end
fit()
end
_1etnojsx.Visible = _aInjdada
if not _aInjdada then
_lpdus1na.closeAnchored(_rzlvogoa._zObovOnb, _1etnojsx)
local _lqldfms = _rzlvogoa._x1iz0lni._lqldfms
if _lqldfms and _lqldfms:IsDescendantOf(_1etnojsx) then
_j1xsOznh._iixejchb(_rzlvogoa._x1iz0lni)
end
end
end
local _xvzOrckm = {
_ofnbvx71 = _0kOpmssp.new(_posjipo6.new(_rzlvogoa, _ktmfljnw, _mizcOluy)),
_aInjdada = _inmyid4(_kurqhh2l, _lzkrsoaj)
_bzgxlm3l = _lzkrsoaj
_zirlshrk()
end,
}
return {
_xvzOrckm = _xvzOrckm,
_zirlshrk = _zirlshrk,
}
end
return table.freeze(_bOylrysw)
end
_inmyid4 _phzj0I3.aY()
local _aifzjs8 = _phzj0I3._lIferb1r.aY
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aY = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _hiqkpemx = _phzj0I3.aE()
local _qmhjrlml = _phzj0I3.aC()
local _iwwvtpmd = _phzj0I3.aA()
local _emezloki,_uz1wltev,_vyxwsxt1 = (5+72), (21+9), 0.(5+3)
local _runcnOt2 = {}
_inmyid4 _runcnOt2.new(_iushyzny, _nnvb1u4x, _mywbcx6, _0vgf11op, _ejnklppa)
local _owtv0s53 = _qmhjrlml._vuj1zm4g(_iushyzny, _nnvb1u4x, {
_rIzty03g = UDim2.fromScale(_vyxwsxt1, _0vgf11op),
_pyuklw4l = UDim2.fromOffset(_emezloki, _uz1wltev),
zIndex = (107+93),
_igokdx52 = _D({(25+29),56,(30+23),(15+40),63}),
_Ig0imlmm = _D({54,(51+5),(48+5),(35+20),63}),
})
_qmhjrlml._vuj1zm4g(_iushyzny, _owtv0s53, {
_pyuklw4l = UDim2.fromScale(1, 1),
zIndex = 201,
_igokdx52 = _D({57,53,61,58}),
_Ig0imlmm = _D({(42+11),(2+53),(35+20),(5+44),(20+38),32}),
_pxvuhumu = true,
})
local _y1olmm2q = Instance.new(_D({18,38,(19+34),(7+50),(46+3)}))
_y1olmm2q.BackgroundColor3 = Color3.new(1, 1, 1)
_y1olmm2q.BorderSizePixel = 0
_y1olmm2q.Position = UDim2.fromOffset(1, 1)
_y1olmm2q.Size = UDim2.new(1, -(1+1), 1, -2)
_y1olmm2q.ZIndex = 202
_y1olmm2q.Parent = _owtv0s53
local _1Oqcbx4k = Instance.new(_D({1,(16+13),19,38,(47+6),(35+13),61,49,58,32}))
_1Oqcbx4k.Rotation = -90
_iushyzny._wdejlhmj:bind(_1Oqcbx4k, _inmyid4()
local _0wxek14y = _iushyzny._wdejlhmj._fpxytunz._0wxek14y
_1Oqcbx4k.Color = ColorSequence.new(_iwwvtpmd.darker(_0wxek14y), _0wxek14y)
end)
_1Oqcbx4k.Parent = _y1olmm2q
local _qkkqliob = Instance.new(_D({0,(26+23),(3+41),32,22,33,32,(27+5),59,(28+30)}))
_qkkqliob.AutoButtonColor = false
_qkkqliob.BackgroundTransparency = 1
_qkkqliob.Font = _qmhjrlml._yjuloscj()
_qkkqliob.Text = _mywbcx6
_qkkqliob.TextSize = (4+10)
_qkkqliob.TextStrokeTransparency = 0
_qkkqliob.TextXAlignment = Enum.TextXAlignment.Left
_qkkqliob.Position = UDim2.fromOffset(5, 0)
_qkkqliob.Size = UDim2.new(1, -(1+3), 1, 0)
_qkkqliob.ZIndex = 203
_iushyzny._wdejlhmj:bind(_qkkqliob, _inmyid4()
_qkkqliob.TextColor3 = _iushyzny._wdejlhmj._fpxytunz._yjuloscj
end)
_qkkqliob.Parent = _y1olmm2q
_hiqkpemx.move(_iushyzny, _qkkqliob, _owtv0s53, 40)
_iushyzny._Oldexx20:connect(_qkkqliob.MouseButton1Down, _inmyid4()
_ejnklppa(_qkkqliob)
end)
end
return table.freeze(_runcnOt2)
end
_inmyid4 _phzj0I3.aZ()
local _aifzjs8 = _phzj0I3._lIferb1r.aZ
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.aZ = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _0kOpmssp = _phzj0I3.aX()
_phzj0I3.aI()
_phzj0I3.b()
local _qmhjrlml = _phzj0I3.aC()
_phzj0I3.aw()
local _posjipo6 = _phzj0I3.aL()
local _rdnlbzt3 = {}
_inmyid4 _rdnlbzt3.new(_rzlvogoa, _ktmfljnw, _Oyqkrqth, _mizcOluy, _wIxsgmpo)
local _iushyzny = _rzlvogoa._iushyzny
local _owtv0s53,_vyxilomq = _0kOpmssp._vuj1zm4g(_rzlvogoa, _ktmfljnw, _Oyqkrqth)
_qmhjrlml._vuj1zm4g(_iushyzny, _vyxilomq, {
_pyuklw4l = UDim2.new(1, 0, 0, (1+1)),
zIndex = (3+2),
_igokdx52 = _D({(45+8),(44+11),(20+35),(32+17),(57+1),32}),
})
_qmhjrlml._mywbcx6(_iushyzny, _vyxilomq, {
_mywbcx6 = _wIxsgmpo,
_rIzty03g = UDim2.fromOffset((3+1), 2),
_pyuklw4l = UDim2.new(1, 0, 0, 18),
zIndex = (2+3),
textSize = 14,
})
local _aufkzlt4,_cfybzjms = _0kOpmssp._ktmfljnw(_vyxilomq, true)
_iushyzny._Oldexx20:connect(_cfybzjms:GetPropertyChangedSignal(_D({21,(46+8),(34+5),59,56,33,(29+3),49,(1+22),(34+25),(8+50),(24+8),49,58,(20+12),(6+1),61,46,49})), _inmyid4(
)
_0kOpmssp.fit(_owtv0s53, _cfybzjms)
end)
_0kOpmssp.fit(_owtv0s53, _cfybzjms)
return _0kOpmssp.new(_posjipo6.new(_rzlvogoa, _aufkzlt4, _mizcOluy))
end
return table.freeze(_rdnlbzt3)
end
_inmyid4 _phzj0I3.a_()
local _aifzjs8 = _phzj0I3._lIferb1r.a_
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.a_ = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _0kOpmssp = _phzj0I3.aX()
local _baze1lnk = _phzj0I3.aI()
_phzj0I3.b()
local _qmhjrlml = _phzj0I3.aC()
_phzj0I3.aw()
local _posjipo6 = _phzj0I3.aL()
local _scmbdOt5 = {}
_inmyid4 _scmbdOt5.new(_rzlvogoa, _ktmfljnw, _Oyqkrqth, _mizcOluy)
local _iushyzny = _rzlvogoa._iushyzny
local _owtv0s53,_vyxilomq = _0kOpmssp._vuj1zm4g(_rzlvogoa, _ktmfljnw, _Oyqkrqth)
local _g1edpst6 = _qmhjrlml._vuj1zm4g(_iushyzny, _vyxilomq, {
_pyuklw4l = UDim2.new(1, 0, 0, 18),
zIndex = 5,
})
_qmhjrlml._0tcaot19(_g1edpst6, 0, true)
local _qIrwqvlf = {}
local _rnOkyz73 = nil
local _inmyid4 choose(_voe0muh)
_rnOkyz73 = _voe0muh
for _kurqhh2l, each in _qIrwqvlf do
local _ahpsfpmc = each == _voe0muh
each._ktmfljnw.Visible = _ahpsfpmc
each._h1Iswwo1.Visible = _ahpsfpmc
each._sOzvdbt9.Visible = _ahpsfpmc
each._dzdOfdt8.Visible = not _ahpsfpmc
each._iipjp1t7(_ahpsfpmc and _D({54,(4+49),(7+48),63,(48+3),38,(47+12),33,(54+4),(21+27)}) or _D({57,53,61,(37+21)}), nil)
end
_0kOpmssp.fit(_owtv0s53, _voe0muh._cfybzjms)
end
return {
_wkkfeihi = _inmyid4(_kurqhh2l, _wIxsgmpo)
local _qkkqliob,_iipjp1t7 = _qmhjrlml._vuj1zm4g(_iushyzny, _g1edpst6, {
_pyuklw4l = UDim2.fromScale(1, 1),
zIndex = 6,
_igokdx52 = _D({57,(43+10),61,58}),
_Ig0imlmm = _D({54,(29+27),53,55,63}),
_fIsIqdef = true,
layoutOrder = #_qIrwqvlf + 1,
})
local _dzdOfdt8 = _qmhjrlml._vuj1zm4g(_iushyzny, _qkkqliob, {
_pyuklw4l = UDim2.fromScale(1, 1),
zIndex = (6+1),
_igokdx52 = _D({(14+43),53,61,58}),
_Ig0imlmm = _D({(19+40),(15+18),32,(22+34),(11+50),(53+5),(24+25)}),
_pxvuhumu = true,
})
_qmhjrlml._mywbcx6(_iushyzny, _qkkqliob, {
_mywbcx6 = _wIxsgmpo,
_pyuklw4l = UDim2.fromScale(1, 1),
zIndex = (3+4),
textSize = (2+12),
})
local _h1Iswwo1 = _qmhjrlml._vuj1zm4g(_iushyzny, _qkkqliob, {
_pyuklw4l = UDim2.new(1, 0, 0, 1),
zIndex = (4+4),
_igokdx52 = _D({53,(50+5),(48+7),(25+24),58,32}),
_ytblfa4b = false,
})
local _sOzvdbt9 = _qmhjrlml._vuj1zm4g(_iushyzny, _qkkqliob, {
_rIzty03g = UDim2.fromScale(0, 1),
_pyuklw4l = UDim2.new(1, 0, 0, 1),
zIndex = (7+2),
_igokdx52 = _D({(30+24),53,55,(31+32),51,38,59,(23+10),(53+5),(38+10)}),
_ytblfa4b = false,
})
local _aufkzlt4,_cfybzjms = _0kOpmssp._ktmfljnw(_vyxilomq, false)
local _voe0muh = {
_qkkqliob = _qkkqliob,
_iipjp1t7 = _iipjp1t7,
_h1Iswwo1 = _h1Iswwo1,
_sOzvdbt9 = _sOzvdbt9,
_dzdOfdt8 = _dzdOfdt8,
_ktmfljnw = _aufkzlt4,
_cfybzjms = _cfybzjms,
}
table.insert(_qIrwqvlf, _voe0muh)
_iushyzny._Oldexx20:connect(_cfybzjms:GetPropertyChangedSignal(_D({21,54,39,(23+36),56,(2+31),(22+10),49,23,59,58,(17+15),49,(4+54),(3+29),(1+6),(6+55),(10+36),49})), _inmyid4(
)
if _rnOkyz73 == _voe0muh then
_0kOpmssp.fit(_owtv0s53, _cfybzjms)
end
end)
for _kurqhh2l, each in _qIrwqvlf do
each._qkkqliob.Size = UDim2.fromScale(1 / #_qIrwqvlf, 1)
end
_iushyzny._Oldexx20:connect(_qkkqliob.InputBegan, _inmyid4(_chysopfd)
if _baze1lnk._ejnklppa(_rzlvogoa, _chysopfd) then
choose(_voe0muh)
end
end)
if #_qIrwqvlf == 1 then
choose(_voe0muh)
end
return _0kOpmssp.new(_posjipo6.new(_rzlvogoa, _aufkzlt4, _mizcOluy))
end,
}
end
return table.freeze(_scmbdOt5)
end
_inmyid4 _phzj0I3.a0()
local _aifzjs8 = _phzj0I3._lIferb1r.a0
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.a0 = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _qmhjrlml = _phzj0I3.aC()
local _idl0bnsq,_nbgrqinc,_pxlOicdo = 18, (6+8), (3+2)
local _hm1ihvta = {}
local _inmyid4 fit(_egzf0utd)
local _mywbcx6 = _egzf0utd._mywbcx6
local _cyfkvptb = _qmhjrlml.measure(_mywbcx6.Text, _nbgrqinc, Vector2.new(_mywbcx6.AbsoluteSize.X, math.huge)).Y
_mywbcx6.Size = UDim2.new(1, -(2+2), 0, _cyfkvptb)
local _txwwxd8v = 10 + 2 + _idl0bnsq + _cyfkvptb + _pxlOicdo
_txwwxd8v = math.max(_txwwxd8v, math.ceil((_cyfkvptb + _pxlOicdo) / (1 - _mywbcx6.Position.Y.Scale)) + (1+1))
if _txwwxd8v ~= _egzf0utd._vuj1zm4g.Size.Y.Offset then
_egzf0utd._vuj1zm4g.Size = UDim2.new(1, -10, 0, _txwwxd8v)
_egzf0utd.resized()
end
end
_inmyid4 _hm1ihvta.new(_iushyzny, _eawj0ftt, _rIzty03g, resized)
local _vuj1zm4g = Instance.new(_D({(13+5),(18+20),53,(47+10),49}))
_vuj1zm4g.BorderColor3 = Color3.fromRGB(248, 51, (45+6))
_vuj1zm4g.BorderMode = Enum.BorderMode.Inset
_vuj1zm4g.Position = _rIzty03g
_vuj1zm4g.Size = UDim2.new(1, -10, 0, 0)
_vuj1zm4g.ZIndex = (1+1)
_vuj1zm4g.Visible = false
_iushyzny._wdejlhmj:bind(_vuj1zm4g, _inmyid4()
_vuj1zm4g.BackgroundColor3 = _iushyzny._wdejlhmj._fpxytunz.background
end)
_vuj1zm4g.Parent = _eawj0ftt
local _lqerhhro = Instance.new(_D({(4+14),(33+5),(12+41),(6+51),(34+15)}))
_lqerhhro.BackgroundColor3 = Color3.fromRGB(117, 22, (13+4))
_lqerhhro.BorderColor3 = Color3.new(0, 0, 0)
_lqerhhro.Position = UDim2.fromOffset(1, 1)
_lqerhhro.Size = UDim2.new(1, -2, 1, -2)
_lqerhhro.ZIndex = 4
_lqerhhro.Parent = _vuj1zm4g
local _juOtrtl = Instance.new(_D({18,(8+30),53,57,49}))
_juOtrtl.BackgroundColor3 = Color3.fromRGB(255, (13+62), (59+16))
_juOtrtl.BorderSizePixel = 0
_juOtrtl.Size = UDim2.new(1, 0, 0, 2)
_juOtrtl.ZIndex = 5
_juOtrtl.Parent = _lqerhhro
local _wIxsgmpo = Instance.new(_D({0,49,(41+3),(22+10),(7+17),53,54,49,56}))
_wIxsgmpo.BackgroundTransparency = 1
_wIxsgmpo.Font = _qmhjrlml._yjuloscj()
_wIxsgmpo.Text = _D({})
_wIxsgmpo.TextColor3 = Color3.fromRGB(255, 55, (54+1))
_wIxsgmpo.TextSize = _nbgrqinc
_wIxsgmpo.TextXAlignment = Enum.TextXAlignment.Left
_wIxsgmpo.Position = UDim2.fromOffset(4, (1+1))
_wIxsgmpo.Size = UDim2.new(1, 0, 0, _idl0bnsq)
_wIxsgmpo.ZIndex = (3+2)
local _svpxxltc = Instance.new(_D({1,29,7,(13+19),(11+27),(29+30),63,(36+13)}))
_svpxxltc.Color = Color3.fromRGB((148+26), 3, 3)
_svpxxltc.LineJoinMode = Enum.LineJoinMode.Miter
_svpxxltc.Parent = _wIxsgmpo
_wIxsgmpo.Parent = _lqerhhro
local _mywbcx6 = _qmhjrlml._mywbcx6(_iushyzny, _lqerhhro, {
_mywbcx6 = _D({}),
_rIzty03g = UDim2.new(0, 4, 0.35, 0),
_pyuklw4l = UDim2.new(1, -(1+3), 0, 15),
zIndex = 5,
textSize = _nbgrqinc,
wrapped = true,
xAlignment = Enum.TextXAlignment.Left,
yAlignment = Enum.TextYAlignment.Top,
})
local _egzf0utd = {
_vuj1zm4g = _vuj1zm4g,
_wIxsgmpo = _wIxsgmpo,
_mywbcx6 = _mywbcx6,
resized = resized,
}
_iushyzny._Oldexx20:connect(_mywbcx6:GetPropertyChangedSignal(_D({21,54,(31+8),(29+30),(38+18),33,(1+31),49,(3+4),(15+46),46,49})), _inmyid4(
)
fit(_egzf0utd)
end)
return _egzf0utd
end
_inmyid4 _hm1ihvta._jaqotuet(_egzf0utd, _wIxsgmpo, _mywbcx6)
_egzf0utd._vuj1zm4g.Visible = _wIxsgmpo ~= nil or _mywbcx6 ~= nil
_egzf0utd._wIxsgmpo.Text = _wIxsgmpo or _D({})
_egzf0utd._mywbcx6.Text = _mywbcx6 or _D({})
fit(_egzf0utd)
_egzf0utd.resized()
end
_inmyid4 _hm1ihvta._txwwxd8v(_egzf0utd)
return (_egzf0utd._vuj1zm4g.Visible and {
_egzf0utd._vuj1zm4g.Size.Y.Offset,
} or {0})[1]
end
return table.freeze(_hm1ihvta)
end
_inmyid4 _phzj0I3.a1()
local _aifzjs8 = _phzj0I3._lIferb1r.a1
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.a1 = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
_phzj0I3.aI()
_phzj0I3.b()
local _rdnlbzt3 = _phzj0I3.a_()
local _qmhjrlml = _phzj0I3.aC()
_phzj0I3.aw()
local _scmbdOt5 = _phzj0I3.a0()
local _hm1ihvta = _phzj0I3.a1()
local _mpczpajd,_icmvikoz,_IjzIoyte = (1+6), 8, (2+6)
local _hccvvxtf = {}
_inmyid4 _hccvvxtf.new(_rzlvogoa, _omfkcln6, _lc1Old7n, _mizcOluy)
local _iushyzny = _rzlvogoa._iushyzny
local _vuj1zm4g = _qmhjrlml._vuj1zm4g(_iushyzny, _omfkcln6, {
_pyuklw4l = UDim2.fromScale(1, 1),
zIndex = 2,
_ytblfa4b = false,
})
local _inmyid4 _ktmfljnw()
local _qblolgpd = Instance.new(_D({7,55,38,59,(42+14),(23+33),(60+1),58,(2+49),(5+13),38,53,(22+35),(25+24)}))
_qblolgpd.BackgroundTransparency = 1
_qblolgpd.BorderSizePixel = 0
_qblolgpd.CanvasSize = UDim2.new()
_qblolgpd.AutomaticCanvasSize = Enum.AutomaticSize.Y
_qblolgpd.TopImage = _D({})
_qblolgpd.BottomImage = _D({})
_qblolgpd.ScrollBarThickness = 0
_qblolgpd.ZIndex = 2
_qblolgpd.Parent = _vuj1zm4g
local _cfybzjms = _qmhjrlml._0tcaot19(_qblolgpd, _icmvikoz)
_cfybzjms.HorizontalAlignment = Enum.HorizontalAlignment.Center
return _qblolgpd
end
local _zqknlOnv,_olfqdljn = _ktmfljnw(), _ktmfljnw()
local _0pOiantg = {
Left = 0,
Right = 0,
}
local _egzf0utd
local _inmyid4 arrange()
local _OkyIlr9s = _hm1ihvta._txwwxd8v(_egzf0utd)
local _0vgf11op = (_OkyIlr9s > 0 and {
(_mpczpajd + _OkyIlr9s + 10),
} or {_mpczpajd})[1]
_zqknlOnv.Position = UDim2.fromOffset(_mpczpajd, _0vgf11op)
_zqknlOnv.Size = UDim2.new(0.(2+3), -10, 1, -_mpczpajd - _0vgf11op)
_olfqdljn.Position = UDim2.new(0.(4+1), 5, 0, _0vgf11op)
_olfqdljn.Size = UDim2.new(0.(4+1), -10, 1, -_mpczpajd - _0vgf11op)
end
_egzf0utd = _hm1ihvta.new(_iushyzny, _vuj1zm4g, UDim2.fromOffset(_IjzIoyte, _mpczpajd), arrange)
arrange()
local _inmyid4 _srqfOOnp(_qblolgpd)
_0pOiantg[_qblolgpd] = _0pOiantg[_qblolgpd] + 1
return (_qblolgpd == _D({(17+7),49,50,(15+17)}) and {_zqknlOnv} or {_olfqdljn})[1], _0pOiantg[_qblolgpd]
end
local _wkkfeihi = {
_lc1Old7n = _lc1Old7n,
groupbox = _inmyid4(_kurqhh2l, _qblolgpd, _wIxsgmpo)
local _dm1zcl6n,_Oyqkrqth = _srqfOOnp(_qblolgpd)
return _rdnlbzt3.new(_rzlvogoa, _dm1zcl6n, _Oyqkrqth, _mizcOluy, _wIxsgmpo)
end,
tabbox = _inmyid4(_kurqhh2l, _qblolgpd)
local _dm1zcl6n,_Oyqkrqth = _srqfOOnp(_qblolgpd)
return _scmbdOt5.new(_rzlvogoa, _dm1zcl6n, _Oyqkrqth, _mizcOluy)
end,
setWarning = _inmyid4(_kurqhh2l, _wIxsgmpo, _mywbcx6)
_hm1ihvta._jaqotuet(_egzf0utd, _wIxsgmpo, _mywbcx6)
end,
}
return {
_wkkfeihi = _wkkfeihi,
_vuj1zm4g = _vuj1zm4g,
}
end
return table.freeze(_hccvvxtf)
end
_inmyid4 _phzj0I3.a2()
local _aifzjs8 = _phzj0I3._lIferb1r.a2
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.a2 = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _baze1lnk = _phzj0I3.aI()
local _hiqkpemx = _phzj0I3.aE()
local _qmhjrlml = _phzj0I3.aC()
_phzj0I3.aw()
local _hccvvxtf = _phzj0I3.a2()
local _emezloki,_uz1wltev,_xlywykn4,_dflvgnti = 550, 650, 550, 300
local _idl0bnsq,_ikplfqtj,_md1ftetk = (14+11), 8, 12
local _inmyid4 makeChrome(_rzlvogoa, layer, config)
local _iushyzny = _rzlvogoa._iushyzny
local _ycu1llkg = _rzlvogoa._ycu1llkg
local _owtv0s53 = _qmhjrlml._vuj1zm4g(_iushyzny, _rzlvogoa._nnvb1u4x, {
_rIzty03g = UDim2.new(0.5, -_emezloki / (1+1), _ycu1llkg and 0 or 0.5, _ycu1llkg and 0 or
-_uz1wltev / (1+1)),
_pyuklw4l = (_ycu1llkg and {
(UDim2.new(0, _emezloki, 0.8, 0)),
} or {
(UDim2.fromOffset(_emezloki, _uz1wltev)),
})[1],
zIndex = 1,
_igokdx52 = _D({54,(3+53),(21+32),(28+27),63}),
_ytblfa4b = false,
_fIsIqdef = true,
})
_hiqkpemx._tcpswe50(_iushyzny, _owtv0s53, _owtv0s53, _idl0bnsq, layer, _inmyid4(_fIsIqdef)
_rzlvogoa.dragging = _fIsIqdef
end, _inmyid4()
return not _rzlvogoa.locked
end)
_hiqkpemx.resize(_iushyzny, _owtv0s53, Vector2.new(_xlywykn4, _dflvgnti), layer)
local _vyxilomq = _qmhjrlml._vuj1zm4g(_iushyzny, _owtv0s53, {
_rIzty03g = UDim2.fromOffset(1, 1),
_pyuklw4l = UDim2.new(1, -2, 1, -(1+1)),
zIndex = 1,
_igokdx52 = _D({57,(26+27),61,58}),
_Ig0imlmm = _D({59,(6+27),(13+19),(21+35),(59+2),(56+2),49}),
_pxvuhumu = true,
})
_qmhjrlml._mywbcx6(_iushyzny, _vyxilomq, {
_mywbcx6 = config._wIxsgmpo,
_pyuklw4l = UDim2.new(1, 0, 0, _idl0bnsq),
zIndex = 1,
textSize = 18,
rich = true,
})
_qmhjrlml._mywbcx6(_iushyzny, _vyxilomq, {
_mywbcx6 = config.game or _D({}),
_rIzty03g = UDim2.fromOffset(-(5+3), 0),
_pyuklw4l = UDim2.new(1, 0, 0, _idl0bnsq),
zIndex = 1,
_Ia111rmo = _D({53,55,55,49,(30+28),32}),
xAlignment = Enum.TextXAlignment.Right,
rich = true,
engineStroke = true,
})
local _lOzuxOsz = _qmhjrlml._vuj1zm4g(_iushyzny, _vyxilomq, {
_rIzty03g = UDim2.fromOffset(8, _idl0bnsq),
_pyuklw4l = UDim2.new(1, -(12+4), 1, -(3+30)),
zIndex = 1,
_igokdx52 = _D({(17+37),53,55,(35+28),(44+7),38,59,33,(16+42),48}),
_Ig0imlmm = _D({59,(1+32),32,(2+54),61,(29+29),49}),
})
local _lyiqcgt0 = _qmhjrlml._vuj1zm4g(_iushyzny, _lOzuxOsz, {
_pyuklw4l = UDim2.fromScale(1, 1),
zIndex = 1,
_igokdx52 = _D({(39+15),53,55,(37+26),51,(30+8),59,33,58,(46+2)}),
_Ig0imlmm = _D({54,(6+50),(29+24),(36+19),(20+43)}),
_pxvuhumu = true,
})
local _bjIlpatl = Instance.new(_D({(6+1),55,38,59,56,(20+36),61,58,(15+36),18,38,53,57,(18+31)}))
_bjIlpatl.BackgroundTransparency = 1
_bjIlpatl.BorderSizePixel = 0
_bjIlpatl.Position = UDim2.fromOffset(0, 4)
_bjIlpatl.Size = UDim2.new(1, -10, 0, 29)
_bjIlpatl.CanvasSize = UDim2.new()
_bjIlpatl.AutomaticCanvasSize = Enum.AutomaticSize.XY
_bjIlpatl.ScrollBarThickness = 0
_bjIlpatl.ScrollingDirection = Enum.ScrollingDirection.X
_bjIlpatl.ZIndex = 1
_bjIlpatl.Parent = _lyiqcgt0
local _aOq0hotm = Instance.new(_D({1,29,4,53,(45+3),48,61,(57+1),51}))
_aOq0hotm.PaddingTop = UDim.new(0, 1)
_aOq0hotm.Parent = _bjIlpatl
local _aOud1ltn = _qmhjrlml._0tcaot19(_bjIlpatl, _ikplfqtj, true)
_aOud1ltn.VerticalAlignment = Enum.VerticalAlignment.Center
for _kurqhh2l, _Oyqkrqth in {
-1,
9999999,
}do
local _zjjwaoto = Instance.new(_D({(7+11),(5+33),(11+42),(45+12),49}))
_zjjwaoto.BackgroundTransparency = 1
_zjjwaoto.Size = UDim2.new()
_zjjwaoto.LayoutOrder = _Oyqkrqth
_zjjwaoto.ZIndex = 1
_zjjwaoto.Parent = _bjIlpatl
end
local _cbdqehtp = _qmhjrlml._vuj1zm4g(_iushyzny, _lyiqcgt0, {
_rIzty03g = UDim2.fromOffset((5+3), (9+29)),
_pyuklw4l = UDim2.new(1, -16, 1, -(27+20)),
zIndex = 1,
_igokdx52 = _D({(8+49),53,(13+48),58}),
_Ig0imlmm = _D({(46+13),(2+31),32,56,(38+23),58,49}),
borderSize = (1+1),
})
local _zwgizOtq = _qmhjrlml._vuj1zm4g(_iushyzny, _cbdqehtp, {
_pyuklw4l = UDim2.fromScale(1, 1),
zIndex = 2,
_igokdx52 = _D({(48+9),53,61,(43+15)}),
_Ig0imlmm = _D({(36+18),56,53,(38+17),(6+57)}),
})
return {
_vuj1zm4g = _owtv0s53,
_bjIlpatl = _bjIlpatl,
_cbdqehtp = _zwgizOtq,
}
end
local _ahmlIstr = {}
_inmyid4 _ahmlIstr.new(_rzlvogoa, layer, config)
local _iushyzny = _rzlvogoa._iushyzny
local _Oldexx20 = _iushyzny._Oldexx20
local _lihq0ots = makeChrome(_rzlvogoa, layer, config)
local _qIrwqvlf = {}
local _inmyid4 edgeColor(_ahpsfpmc)
return (_ahpsfpmc and {
(Color3.new(0, 0, 0)),
} or {
(Color3.fromRGB(25, 25, (16+9))),
})[1]
end
local _inmyid4 choose(_rnOkyz73)
for _kurqhh2l, _voe0muh in _qIrwqvlf do
local _ahpsfpmc = _voe0muh == _rnOkyz73
_voe0muh._eawj0ftt._vuj1zm4g.Visible = _ahpsfpmc
_voe0muh._h1Iswwo1.Visible = _ahpsfpmc
_voe0muh._iipjp1t7(_ahpsfpmc and _D({57,53,(59+2),58}) or _D({(40+14),(41+12),(7+48),(2+61),51,38,59,(20+13),(34+24),48}), nil)
_voe0muh._mkdwcfn8(_ahpsfpmc and _D({50,59,58,32}) or _D({(24+24),(50+11),57}))
_voe0muh._o1svIg4i.Color = edgeColor(_ahpsfpmc)
end
end
local _O0kO1tpu = {
_vuj1zm4g = _lihq0ots._vuj1zm4g,
_wkkfeihi = _inmyid4(_kurqhh2l, _lc1Old7n, _mizcOluy)
local _eawj0ftt = _hccvvxtf.new(_rzlvogoa, _lihq0ots._cbdqehtp, _lc1Old7n, _mizcOluy)
local _qkkqliob,_iipjp1t7 = _qmhjrlml._vuj1zm4g(_iushyzny, _lihq0ots._bjIlpatl, {
_pyuklw4l = UDim2.new(0, _qmhjrlml.measure(_lc1Old7n, (8+8)).X + _md1ftetk, 0.(62+13), 0),
zIndex = 1,
_igokdx52 = _D({(48+6),(14+39),(39+16),(44+19),(1+50),(25+13),59,(17+16),58,48}),
_Ig0imlmm = _D({59,(30+3),32,56,61,(3+55),49}),
borderSize = 2,
_fIsIqdef = true,
layoutOrder = #_qIrwqvlf + 1,
})
local _0avztvtu = _qmhjrlml._vuj1zm4g(_iushyzny, _qkkqliob, {
_pyuklw4l = UDim2.fromScale(1, 1),
zIndex = (1+1),
})
local _o1svIg4i = Instance.new(_D({1,(12+17),(2+5),(25+7),(1+37),(53+6),(20+43),(14+35)}))
_o1svIg4i.Color = edgeColor(false)
_o1svIg4i.LineJoinMode = Enum.LineJoinMode.Miter
_o1svIg4i.Parent = _0avztvtu
local _h1Iswwo1 = _qmhjrlml._vuj1zm4g(_iushyzny, _qkkqliob, {
_pyuklw4l = UDim2.new(1, 0, 0, 1),
zIndex = 104,
_igokdx52 = _D({53,55,(49+6),(15+34),(17+41),(30+2)}),
_ytblfa4b = false,
})
local _kurqhh2l,_mkdwcfn8 = _qmhjrlml._mywbcx6(_iushyzny, _qkkqliob, {
_mywbcx6 = _lc1Old7n,
_pyuklw4l = UDim2.new(1, 0, 1, -1),
zIndex = 1,
_Ia111rmo = _D({(46+2),(39+22),57}),
})
local _voe0muh = {
_eawj0ftt = _eawj0ftt,
_iipjp1t7 = _iipjp1t7,
_mkdwcfn8 = _mkdwcfn8,
_h1Iswwo1 = _h1Iswwo1,
_o1svIg4i = _o1svIg4i,
}
table.insert(_qIrwqvlf, _voe0muh)
_Oldexx20:connect(_qkkqliob.InputBegan, _inmyid4(_chysopfd)
if _baze1lnk._ejnklppa(_rzlvogoa, _chysopfd) then
choose(_voe0muh)
end
end)
if #_qIrwqvlf == 1 then
choose(_voe0muh)
end
return _eawj0ftt
end,
}
return _O0kO1tpu
end
return table.freeze(_ahmlIstr)
end
_inmyid4 _phzj0I3.a3()
local _aifzjs8 = _phzj0I3._lIferb1r.a3
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.a3 = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _jcynmom6 = _phzj0I3.az()
_phzj0I3.aI()
_phzj0I3.b()
local _xlsxaonm = _phzj0I3.aJ()
local _niqdfhn5 = _phzj0I3.aF()
local _qmhjrlml = _phzj0I3.aC()
local _awirkInt = _phzj0I3.aK()
_phzj0I3.aw()
local _lpdus1na = _phzj0I3.aG()
local _iwwvtpmd = _phzj0I3.aA()
local _bOylrysw = _phzj0I3.aY()
local _lwkbI1d = _phzj0I3.c()
local _ozvye01u = _phzj0I3.k()
local _ideorrm3 = _phzj0I3.ax()
local _uienvxmh = _phzj0I3.aB()
local _j1xsOznh = _phzj0I3.aH()
local _runcnOt2 = _phzj0I3.aZ()
local _ahmlIstr = _phzj0I3.a3()
local _qvd0xntv,_xsjInftw,_llslIl8m,_aakhrgtx,_dstzytty = 997, 998, 999, 1000, 1001
local _gztlsltz = {}
local _inmyid4 layer(_Oldexx20, parent, _Oyqkrqth, ignoreInset)
local _nnvb1u4x = _lwkbI1d._0Ocjin9x(_Oldexx20, Instance.new(_D({(5+2),55,38,(42+7),49,58,19,33,(15+46)})))
_nnvb1u4x.DisplayOrder = _Oyqkrqth
_nnvb1u4x.IgnoreGuiInset = ignoreInset == true
_nnvb1u4x.ResetOnSpawn = false
_nnvb1u4x.ZIndexBehavior = Enum.ZIndexBehavior.Global
_nnvb1u4x.Parent = parent
return _nnvb1u4x
end
local _inmyid4 mobilePlatform()
local _lzhdtO0,_bopzpg18 = pcall(_inmyid4()
return _ozvye01u.UserInputService:GetPlatform()
end)
return _lzhdtO0 and (_bopzpg18 == Enum.Platform.Android or _bopzpg18 == Enum.Platform.IOS)
end
_inmyid4 _gztlsltz.new(_Oldexx20, config)
local _vmgycOmw = _ozvye01u.UserInputService
local _ycu1llkg = mobilePlatform()
local _nnvb1u4x = layer(_Oldexx20, config.parent, _llslIl8m)
local _lrhmfuu0 = layer(_Oldexx20, config.parent, _xsjInftw)
local _xlidhsu1 = layer(_Oldexx20, config.parent, _aakhrgtx)
local _nxdyqxu2 = layer(_Oldexx20, config.parent, _dstzytty)
local _n1OcIlu3 = layer(_Oldexx20, config.parent, _qvd0xntv, true)
local _wdejlhmj = _uienvxmh.new(_Oldexx20, _iwwvtpmd._fpxytunz(_iwwvtpmd.BUILT_IN[1]._fpxytunz))
local _iushyzny = _qmhjrlml.new(_wdejlhmj, _Oldexx20)
local _zObovOnb = _lpdus1na.new(_Oldexx20)
local _lOnexcnx = _awirkInt.new(_iushyzny, _nnvb1u4x)
local _rzlvogoa = {
_iushyzny = _iushyzny,
_nnvb1u4x = _nnvb1u4x,
_zObovOnb = _zObovOnb,
_x1iz0lni = _j1xsOznh.new(_iushyzny, _zObovOnb, _nnvb1u4x),
_ekndlesh = _niqdfhn5.new(_iushyzny, _nnvb1u4x, _ycu1llkg),
_wgf1eye4 = _ideorrm3.new(config._bplhsef),
_bplhsef = config._bplhsef,
_tvqupI13 = _inmyid4(_mywbcx6, _ugnpmxc4)
_awirkInt._aInjdada(_lOnexcnx, _mywbcx6, _ugnpmxc4)
end,
_ycu1llkg = _ycu1llkg,
dragging = false,
locked = false,
_xOelgfr0 = nil,
}
local _wn11tsu4 = table._pgjgIl1q(_rzlvogoa)
_wn11tsu4._nnvb1u4x = _xlidhsu1
_wn11tsu4._x1iz0lni = _j1xsOznh.new(_iushyzny, _zObovOnb, _xlidhsu1)
_wn11tsu4.dragging = false
local _dOwoyOu5 = {}
local _O0kO1tpu = _ahmlIstr.new(_rzlvogoa, _lrhmfuu0, {
_wIxsgmpo = config._wIxsgmpo,
game = config.game,
})
local _eioptsu6 = Instance.new(_D({0,(5+44),44,32,22,(24+9),(15+17),(30+2),(38+21),(54+4)}))
_eioptsu6.BackgroundTransparency = 1
_eioptsu6.Size = UDim2.new()
_eioptsu6.Text = _D({})
_eioptsu6.Modal = false
_eioptsu6.Parent = _nnvb1u4x
local _pOwbxqno = _xlsxaonm.new(_iushyzny, _nxdyqxu2)
local _ghuvOdu7
_ghuvOdu7 = {
_wdejlhmj = _wdejlhmj,
_O0kO1tpu = _O0kO1tpu,
_lOnexcnx = _lOnexcnx,
_ekndlesh = _rzlvogoa._ekndlesh,
_aafwinm9 = _jcynmom6.new(_Oldexx20, _n1OcIlu3, _ycu1llkg),
_ytblfa4b = false,
menuKeybind = nil,
setMenuKeybind = _inmyid4(self, _vj0xvhrq)
assert(self.menuKeybind == nil, _D({0,(23+37),(31+18),(43+73),(36+21),(15+34),58,(28+5),116,63,49,45,(49+5),61,58,(23+25),116,(39+22),39,116,39,(16+33),32,(22+94),(49+10),58,(28+27),49}))
self.menuKeybind = _vj0xvhrq
_Oldexx20:add(_vj0xvhrq:onPressed(_inmyid4()
if _vj0xvhrq._vwzrjwbd ~= _D({(22+3),22,101}) and _vj0xvhrq._vwzrjwbd ~= _D({25,(14+8),(45+57)}) then
self:_wwrvacg6()
end
end))
end,
_xvzOrckm = _inmyid4(_kurqhh2l, _mizcOluy, _gwwgpilw)
local _wOddxb22 = _bOylrysw.new(_wn11tsu4, _mizcOluy, _gwwgpilw, _inmyid4(
)
return _ghuvOdu7._ytblfa4b
end, _inmyid4()
return not _rzlvogoa.locked
end, _inmyid4()
return _O0kO1tpu._vuj1zm4g
end)
table.insert(_dOwoyOu5, _wOddxb22._zirlshrk)
return _wOddxb22._xvzOrckm
end,
setVisible = _inmyid4(self, _ytblfa4b)
if _ytblfa4b == self._ytblfa4b or _Oldexx20.closed then
return
end
self._ytblfa4b = _ytblfa4b
_lpdus1na.closeAll(_zObovOnb)
_j1xsOznh._iixejchb(_rzlvogoa._x1iz0lni)
_j1xsOznh._iixejchb(_wn11tsu4._x1iz0lni)
for _kurqhh2l, _zirlshrk in _dOwoyOu5 do
_zirlshrk()
end
_eioptsu6.Modal = _ytblfa4b
_O0kO1tpu._vuj1zm4g.Visible = _ytblfa4b
_jcynmom6._aInjdada(self._aafwinm9, _ytblfa4b)
if _ytblfa4b then
_xlsxaonm._aInjdada(_pOwbxqno)
else
_xlsxaonm._iixejchb(_pOwbxqno)
end
end,
_wwrvacg6 = _inmyid4(self)
self:setVisible(not self._ytblfa4b)
end,
_tvqupI13 = _inmyid4(_kurqhh2l, _mywbcx6, _ugnpmxc4)
_rzlvogoa._tvqupI13(_mywbcx6, _ugnpmxc4)
end,
}
_Oldexx20:connect(_vmgycOmw.InputBegan, _inmyid4(
_chysopfd,
processed
)
if _ghuvOdu7.menuKeybind or _chysopfd.UserInputType ~= Enum.UserInputType.Keyboard then
return
end
if _chysopfd.KeyCode == Enum.KeyCode.RightControl or (_chysopfd.KeyCode == Enum.KeyCode.Insert and not processed) then
_ghuvOdu7:_wwrvacg6()
end
end)
if _ycu1llkg then
_runcnOt2.new(_iushyzny, _nnvb1u4x, _D({0,59,51,(18+33),(44+12),(16+33),(85+31),1,(28+1)}), 0.018, _inmyid4()
_ghuvOdu7:_wwrvacg6()
end)
_runcnOt2.new(_iushyzny, _nnvb1u4x, _D({(11+13),59,55,(59+4),(110+6),1,29}), 0.075, _inmyid4(
_qkkqliob
)
_rzlvogoa.locked = not _rzlvogoa.locked
_qkkqliob.Text = _rzlvogoa.locked and _D({1,(52+6),56,(33+26),(52+3),63,116,1,29}) or _D({(12+12),(21+38),(31+24),63,116,1,29})
end)
end
return _ghuvOdu7
end
return table.freeze(_gztlsltz)
end
_inmyid4 _phzj0I3.a4()
local _aifzjs8 = _phzj0I3._lIferb1r.a4
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.a4 = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _jcynmom6 = _phzj0I3.az()
_phzj0I3.b()
_phzj0I3.a4()
local _qmmgelu8 = {}
_qmmgelu8.THEME_IDS = table.freeze({
_D({54,53,55,(43+20),51,38,(45+14),33,58,(44+4),121,55,(15+44),56,59,38}),
_D({(22+32),(19+34),(41+14),63,(29+22),38,(8+51),(28+5),(28+30),(20+28),(95+26),(22+10),38,53,(28+30),39,36,53,(26+12),49,(27+31),(51+4),(41+4)}),
_D({54,53,55,63,51,38,(12+47),33,(57+1),(17+31),(79+42),54,(50+6),(3+30),(31+7)}),
_D({54,(27+26),55,(20+43),(8+43),38,59,(21+12),58,48,(97+24),(43+12),59,(25+33),(19+13),(16+22),(6+47),(31+8),(27+5)}),
_D({54,(52+1),(15+40),63,51,(28+10),59,(20+13),58,48,(117+4),(20+19),(26+27),32,33,38,(4+49),(26+6),(45+16),59,58}),
_D({(31+23),53,(50+5),63,51,38,(12+47),33,(55+3),(5+43),121,(16+38),38,61,(4+47),(33+27),32,58,(20+29),(10+29),39}),
})
_inmyid4 _qmmgelu8.build(_ghuvOdu7, _wkkfeihi)
local _aafwinm9 = _ghuvOdu7._aafwinm9
local _comdkOu9 = _aafwinm9._gexmre6t
local _xdvqqrpi = _wkkfeihi:_ojzytcmn(_D({(11+11),(46+7),55,(59+4),51,38,(49+10),33,58,48,116,(19+4),59,56,(27+32),38})):_xdvqqrpi(_D({(10+44),(37+16),(18+37),63,51,(37+1),(50+9),33,(25+33),(27+21),(96+25),55,(15+44),56,(50+9),38}), {
default = _comdkOu9._xdvqqrpi,
})
local _qIgyuqn9 = _wkkfeihi:_itagfds5(_D({54,(2+51),55,63,(48+3),38,59,(27+6),(55+3),(17+31),121,(22+10),38,53,(10+48),39,36,(10+43),(11+27),(29+20),58,55,45}), {
_mywbcx6 = _D({0,38,(4+49),58,39,36,53,38,49,(55+3),(32+23),(41+4)}),
_Omzkems1 = false,
default = _comdkOu9._qIgyuqn9,
min = 0,
max = 1,
rounding = 2,
})
local _Oiwvrqma = _qIgyuqn9:_itagfds5(_D({54,(34+19),55,(44+19),(21+30),38,59,(19+14),58,(24+24),(91+30),54,56,(18+15),38}), {
_mywbcx6 = _D({(8+14),(22+34),(31+2),(33+5)}),
_Omzkems1 = false,
default = _comdkOu9._Oiwvrqma,
min = 0,
max = (25+25),
rounding = 0,
})
local _rjcIjpua = _wkkfeihi:_itagfds5(_D({(41+13),(25+28),(20+35),(2+61),(15+36),38,(33+26),33,(37+21),(32+16),121,55,(53+6),58,(29+3),38,(23+30),39,32}), {
_mywbcx6 = _D({(13+10),59,58,(19+13),38,53,39,(25+7)}),
_Omzkems1 = false,
default = _comdkOu9._rjcIjpua,
min = -10,
max = 10,
rounding = 1,
})
local _lOkrOImg = _rjcIjpua:_itagfds5(_D({54,(38+15),55,63,51,(4+34),59,(8+25),58,(46+2),(91+30),39,(34+19),32,33,38,53,(3+29),61,59,(12+46)}), {
_mywbcx6 = _D({(2+5),53,(26+6),33,(5+33),53,(22+10),(33+28),59,58}),
_Omzkems1 = false,
default = _comdkOu9._lOkrOImg,
min = -10,
max = 10,
rounding = 1,
})
local _hidqjqr3 = _wkkfeihi:_itagfds5(_D({(34+20),(39+14),55,(57+6),51,38,59,(18+15),58,48,(47+74),54,(17+21),61,(49+2),(34+26),(17+15),58,49,(6+33),39}), {
_mywbcx6 = _D({(8+14),(37+1),61,(7+44),60,(28+4),58,49,(14+25),(33+6)}),
_Omzkems1 = false,
default = _comdkOu9._hidqjqr3,
min = -1,
max = 1,
rounding = 1,
})
local _inmyid4 _iipjp1t7()
_jcynmom6._iipjp1t7(_aafwinm9, _inmyid4(_gexmre6t)
_gexmre6t._xdvqqrpi = _xdvqqrpi._ymOwsg89
_gexmre6t._qIgyuqn9 = _qIgyuqn9._ymOwsg89
_gexmre6t._Oiwvrqma = _Oiwvrqma._ymOwsg89
_gexmre6t._rjcIjpua = _rjcIjpua._ymOwsg89
_gexmre6t._lOkrOImg = _lOkrOImg._ymOwsg89
_gexmre6t._hidqjqr3 = _hidqjqr3._ymOwsg89
end)
end
_xdvqqrpi:onChanged(_iipjp1t7)
for _kurqhh2l, _itagfds5 in {
_qIgyuqn9,
_Oiwvrqma,
_rjcIjpua,
_lOkrOImg,
_hidqjqr3,
}do
_itagfds5:onChanged(_iipjp1t7)
end
end
return table.freeze(_qmmgelu8)
end
_inmyid4 _phzj0I3.a5()
local _aifzjs8 = _phzj0I3._lIferb1r.a5
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.a5 = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _qh1wurlb = _phzj0I3.ar()
local _0bprzblh = _phzj0I3._rOvzfm4q()
local _nqtbnoub = {}
local _inmyid4 fileName(_ymOwsg89)
return type(_ymOwsg89) == _D({39,(15+17),(10+28),61,(38+20),(49+2)}) and _qh1wurlb.validName(_ymOwsg89)
end
_inmyid4 _nqtbnoub.read()
local _0kjgyrjv,_y0Oi1slm = _qh1wurlb.read(_0bprzblh._gexmre6t())
local _lOlrxvuc = {
_wdejlhmj = nil,
autoload = {},
}
if _y0Oi1slm then
return _lOlrxvuc, _y0Oi1slm
end
if _0kjgyrjv == nil then
return _lOlrxvuc, nil
end
if type(_0kjgyrjv) ~= _D({32,53,54,56,(11+38)}) then
return _lOlrxvuc, _D({7,53,34,(35+14),(27+21),(111+5),36,(24+14),(19+30),50,49,(16+22),49,58,55,49,39,116,(33+20),(17+21),(3+46),(56+60),(29+29),59,(6+26),116,53,(53+5),116,(56+3),(41+13),62,49,55,32})
end
if _0kjgyrjv._wu1itwlq ~= nil and _0kjgyrjv._wu1itwlq ~= 1 and _0kjgyrjv._wu1itwlq ~= _0bprzblh.LAYOUT then
return _lOlrxvuc, _D({7,53,(26+8),(2+47),48,(58+58),(16+20),38,49,(28+22),(27+22),38,(5+44),58,55,49,39,116,33,(12+27),(45+4),116,53,(5+53),(43+73),33,(15+43),39,33,36,36,59,(25+13),(4+28),(31+18),(32+16),116,56,53,45,(19+40),(12+21),32})
end
if fileName(_0kjgyrjv._wdejlhmj) then
_lOlrxvuc._wdejlhmj = _0kjgyrjv._wdejlhmj
end
if type(_0kjgyrjv.autoload) == _D({32,(3+50),54,56,49}) then
for _qsnewa1p, config in _0kjgyrjv.autoload do
if type(_qsnewa1p) == _D({39,(6+26),38,61,(9+49),51}) and fileName(config) then
_lOlrxvuc.autoload[_qsnewa1p] = config
end
end
end
return _lOlrxvuc, nil, _0kjgyrjv._wu1itwlq or 1
end
_inmyid4 _nqtbnoub._yvticj60(change)
local _lOlrxvuc,_y0Oi1slm,_cfybzjms = _nqtbnoub.read()
if _y0Oi1slm then
return _y0Oi1slm
end
change(_lOlrxvuc)
return _qh1wurlb.write(_0bprzblh._gexmre6t(), {
_wu1itwlq = _cfybzjms or _0bprzblh.LAYOUT,
_wdejlhmj = _lOlrxvuc._wdejlhmj,
autoload = _lOlrxvuc.autoload,
})
end
return table.freeze(_nqtbnoub)
end
_inmyid4 _phzj0I3.a6()
local _aifzjs8 = _phzj0I3._lIferb1r.a6
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.a6 = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
_phzj0I3.b()
local _qh1wurlb = _phzj0I3.ar()
_phzj0I3.a4()
local _IcqjiOm1 = _phzj0I3.aw()
local _0bprzblh = _phzj0I3._rOvzfm4q()
local _nqtbnoub = _phzj0I3.a6()
local _ozvye01u = _phzj0I3.k()
local _lOj1shud = {}
local _inmyid4 save(_0lb1doug)
return _IcqjiOm1.save(_0lb1doug._gexmre6t, _0lb1doug._wmd0ipik, _IcqjiOm1.save(_0lb1doug.game))
end
local _inmyid4 load(_0lb1doug, _0kjgyrjv)
local _t1phbyue = _IcqjiOm1.load(_0lb1doug.game, _0kjgyrjv)
local _1hhawuuf = _IcqjiOm1.load(_0lb1doug._gexmre6t, _0kjgyrjv, _0lb1doug._wmd0ipik)
return _t1phbyue or _1hhawuuf
end
local _inmyid4 decode(_mywbcx6)
local _lzhdtO0,_anqlayjw = pcall(_inmyid4()
return _ozvye01u.HttpService:JSONDecode(_mywbcx6)
end)
return (_lzhdtO0 and {_anqlayjw} or {nil})[1]
end
local _inmyid4 addManage(_bwq0csuj, _ewr1lOui)
local _ghuvOdu7,_ofnbvx71,_0lb1doug,_lwrlyk1x = _bwq0csuj._ghuvOdu7, _bwq0csuj._ofnbvx71, _bwq0csuj._0lb1doug, _bwq0csuj._lwrlyk1x
_ofnbvx71:_qkkqliob({
_mywbcx6 = _D({(20+3),38,49,(16+37),32,49,116,(8+47),(3+56),58,(3+47),61,(9+42)}),
callback = _inmyid4()
local _lc1Old7n = _ewr1lOui._ymOwsg89
if not _qh1wurlb.validName(_lc1Old7n) then
_ghuvOdu7:_tvqupI13(_D({29,(12+46),34,(3+50),56,61,(31+17),(64+52),(14+41),(29+30),58,50,61,(46+5),(7+109),58,53,57,49,116,(117+7),(17+32),57,(12+24),32,(1+44),125}), (1+1))
return
end
local _olcxlmp = _qh1wurlb.write(_lwrlyk1x(_lc1Old7n), save(_0lb1doug))
if _olcxlmp then
_ghuvOdu7:_tvqupI13(string.format(_D({(1+17),53,61,56,(7+42),(32+16),116,(24+8),59,(90+26),39,(27+26),(8+26),(39+10),116,55,59,58,50,61,(29+22),110,(101+15),113,(34+5)}), tostring(_olcxlmp)))
return
end
_ghuvOdu7:_tvqupI13(string.format(_D({23,(9+29),(19+30),53,32,(13+36),48,(92+24),55,(4+55),58,50,(2+59),(15+36),116,(89+29),(103+10),39,118}), tostring(_lc1Old7n)))
_bwq0csuj.refresh()
end,
}):_qkkqliob({
_mywbcx6 = _D({(19+5),(11+48),53,48,(80+36),(39+16),(46+13),(30+28),(21+29),(52+9),(48+3)}),
callback = _inmyid4()
local _lc1Old7n = _bwq0csuj._rnOkyz73(_D({(36+20),59,(3+50),48}))
if _lc1Old7n then
local _olcxlmp = _bwq0csuj.loadNamed(_lc1Old7n)
_ghuvOdu7:_tvqupI13((_olcxlmp and {
string.format(_D({(5+13),(41+12),61,(55+1),49,48,116,32,59,116,56,59,(25+28),(35+13),(86+30),(23+32),(57+2),58,(49+1),61,(6+45),110,(89+27),(23+90),(32+7)}), tostring(_olcxlmp)),
} or {
string.format(_D({24,(49+10),(22+31),48,(31+18),(28+20),(65+51),(24+31),59,58,50,61,51,(84+32),(9+109),(17+96),39,(92+26)}), tostring(_lc1Old7n)),
})[1])
end
end,
})
_ofnbvx71:_qkkqliob({
_mywbcx6 = _D({(15+12),(15+19),49,38,35,38,(20+41),(3+29),(31+18),116,(6+49),(43+16),58,(2+48),(59+2),(23+28)}),
doubleClick = true,
callback = _inmyid4()
local _lc1Old7n = _bwq0csuj._rnOkyz73(_D({59,34,49,38,35,(32+6),61,32,(41+8)}))
if _lc1Old7n then
local _olcxlmp = _qh1wurlb.write(_lwrlyk1x(_lc1Old7n), save(_0lb1doug))
_ghuvOdu7:_tvqupI13((_olcxlmp and {
string.format(_D({(3+15),(47+6),(46+15),(29+27),49,48,(59+57),(20+12),(8+51),116,(14+45),34,49,38,35,38,61,(6+26),49,(100+16),(49+6),59,58,50,61,(7+44),110,116,(37+76),39}), tostring(_olcxlmp)),
} or {
string.format(_D({27,(32+2),(13+36),(2+36),(32+3),38,59,(30+2),(8+41),(39+77),(15+40),59,(2+56),50,61,(20+31),116,(12+106),(1+112),(29+10),(63+55)}), tostring(_lc1Old7n)),
})[1])
end
end,
}):_qkkqliob({
_mywbcx6 = _D({16,(35+14),(12+44),49,32,49,116,55,(5+54),(3+55),(22+28),61,(40+11)}),
doubleClick = true,
callback = _inmyid4()
local _lc1Old7n = _bwq0csuj._rnOkyz73(_D({(4+44),49,(42+14),(34+15),(16+16),(37+12)}))
if not _lc1Old7n then
return
end
local _olcxlmp = _qh1wurlb.delete(_lwrlyk1x(_lc1Old7n))
if _olcxlmp then
_ghuvOdu7:_tvqupI13(string.format(_D({18,(26+27),(9+52),(48+8),(45+4),48,(110+6),32,(46+13),(104+12),(34+14),(34+15),(47+9),49,32,(36+13),(2+114),55,59,(15+43),(16+34),61,51,110,(58+58),(85+28),39}), tostring(_olcxlmp)))
return
end
_ghuvOdu7:_tvqupI13(string.format(_D({16,49,56,49,32,(24+25),(30+18),(24+92),(52+3),59,(24+34),50,61,51,(108+8),(29+89),113,39,118}), tostring(_lc1Old7n)))
_bwq0csuj.refresh()
end,
})
_ofnbvx71:_qkkqliob({
_mywbcx6 = _D({6,49,(43+7),(5+33),49,39,(58+2),116,56,(9+52),(35+4),32}),
callback = _bwq0csuj.refresh,
})
end
local _inmyid4 addAutoload(_bwq0csuj)
local _ghuvOdu7,_ofnbvx71,_qsnewa1p = _bwq0csuj._ghuvOdu7, _bwq0csuj._ofnbvx71, _bwq0csuj._qsnewa1p
local _ojzytcmn
local _inmyid4 _aInjdada()
local _lc1Old7n = _nqtbnoub.read().autoload[_qsnewa1p]
_ojzytcmn:setText(string.format(_D({23,(31+2),38,38,49,(49+9),32,(89+27),53,33,32,(3+56),(26+30),59,(35+18),(15+33),116,55,59,58,(2+48),61,(25+26),110,116,(42+71),39}), tostring(_lc1Old7n or _D({(14+44),59,58,49}))))
end
_ofnbvx71:_qkkqliob({
_mywbcx6 = _D({(3+4),(22+27),(14+18),(102+14),(19+34),(31+2),(18+14),59,(35+21),59,(29+24),48}),
callback = _inmyid4()
local _lc1Old7n = _bwq0csuj._rnOkyz73(_D({39,(1+48),32,116,(49+4),33,(26+6),59,56,(39+20),53,(44+4)}))
if not _lc1Old7n then
return
end
local _olcxlmp = _nqtbnoub._yvticj60(_inmyid4(
_lOlrxvuc
)
_lOlrxvuc.autoload[_qsnewa1p] = _lc1Old7n
end)
_aInjdada()
_ghuvOdu7:_tvqupI13(_olcxlmp or string.format(_D({7,49,(3+29),116,118,(112+1),(29+10),118,(45+71),32,(22+37),116,53,(23+10),(30+2),59,(43+73),(54+2),59,(32+21),(6+42)}), tostring(_lc1Old7n)))
end,
}):_qkkqliob({
_mywbcx6 = _D({6,(5+44),57,(3+56),34,(4+45),(35+81),(5+48),33,32,59,(21+35),59,53,48}),
callback = _inmyid4()
local _olcxlmp = _nqtbnoub._yvticj60(_inmyid4(
_lOlrxvuc
)
_lOlrxvuc.autoload[_qsnewa1p] = nil
end)
_aInjdada()
_ghuvOdu7:_tvqupI13(_olcxlmp or _D({38,49,57,(55+4),34,(11+38),48,116,(24+29),(27+6),32,(38+21),(3+53),(15+44),53,48}))
end,
})
_ojzytcmn = _ofnbvx71:_ojzytcmn(_D({23,(19+14),38,(21+17),49,58,(7+25),(113+3),53,33,32,(14+45),56,(54+5),53,(29+19),116,(33+22),59,(23+35),(27+23),(30+31),51,110,116,(9+49),(7+52),(51+7),(35+14)}), true)
_aInjdada()
return _inmyid4()
local _lc1Old7n = _nqtbnoub.read().autoload[_qsnewa1p]
if not _lc1Old7n then
return
end
local _olcxlmp = _bwq0csuj.loadNamed(_lc1Old7n)
_ghuvOdu7:_tvqupI13((_olcxlmp and {
string.format(_D({18,53,(36+25),56,49,48,116,(27+5),(25+34),116,56,59,53,(3+45),(25+91),(36+17),(30+3),32,(10+49),(4+52),59,(44+9),48,(57+59),55,59,(26+32),(28+22),(33+28),(45+6),110,(65+51),(27+86),39}), tostring(_olcxlmp)),
} or {
string.format(_D({21,(6+27),(5+27),(34+25),(72+44),(30+26),(35+24),53,48,(4+45),(21+27),116,(15+40),(45+14),(48+10),50,61,51,(111+5),118,(5+108),(13+26),(107+11)}), tostring(_lc1Old7n)),
})[1])
end
end
local _inmyid4 addClipboard(_bwq0csuj)
local _ghuvOdu7,_ofnbvx71,_0lb1doug = _bwq0csuj._ghuvOdu7, _bwq0csuj._ofnbvx71, _bwq0csuj._0lb1doug
local _il0Oytuh = _ofnbvx71:_chysopfd(_D({(42+13),(3+56),58,50,(32+29),(33+18),121,(58+3),(51+6),(7+29),59,(15+23),(9+23)}), {
_mywbcx6 = _D({(26+3),(14+43),(21+15),59,(21+17),(2+30),116,50,38,59,(9+48),116,(36+19),(11+45),61,(35+1),54,59,53,(21+17),(47+1)}),
placeholder = _D({4,(20+33),(11+28),32,49,(86+30),55,(1+58),58,50,(55+6),51,(19+97),60,(13+36),(20+18),49,122,122,(88+34)}),
})
_il0Oytuh:onChanged(_inmyid4(raw)
if raw == _D({}) then
return
end
_il0Oytuh:_jaqotuet(_D({}))
local _anqlayjw = decode(raw)
if type(_anqlayjw) ~= _D({(16+16),53,(4+50),(38+18),49}) or _anqlayjw._0vssbb5q == nil then
_ghuvOdu7:_tvqupI13(_D({(8+10),53,61,56,49,48,116,(13+19),(11+48),(86+30),(38+18),(43+16),(15+38),48,(31+85),(11+25),53,(35+4),(4+28),49,116,(53+2),59,(53+5),50,(18+43),(9+42),120,116,(12+36),(5+56),(15+33),(14+102),(1+44),59,33,(115+1),55,59,(2+34),45,116,61,32,(19+97),36,(30+8),59,36,49,38,(54+2),45,107}))
return
end
local _olcxlmp = load(_0lb1doug, _anqlayjw)
_ghuvOdu7:_tvqupI13((_olcxlmp and {
string.format(_D({18,(28+25),61,56,49,48,(22+94),(21+11),59,116,56,59,(40+13),48,116,(5+50),59,(1+57),50,61,51,110,116,(76+37),39}), tostring(_olcxlmp)),
} or {
_D({(12+12),59,53,48,(45+4),(42+6),116,55,(54+5),(23+13),(40+21),49,48,(21+95),55,59,58,(35+15),(8+53),(26+25),117}),
})[1])
end)
_ofnbvx71:_qkkqliob({
_mywbcx6 = _D({23,(31+28),(27+9),45,(34+82),55,59,(8+50),(4+46),(50+11),(28+23),(3+113),(16+16),59,(7+109),(14+41),(11+45),61,(28+8),54,(22+37),53,38,(15+33)}),
callback = _inmyid4()
local _lc1Old7n = _bwq0csuj._rnOkyz73(_D({(34+21),(13+46),(1+35),45}))
if not _lc1Old7n then
return
end
if type(setclipboard) ~= _D({50,(7+26),58,55,(4+28),(6+55),59,(8+50)}) then
_ghuvOdu7:_tvqupI13(_D({18,53,61,(46+10),(26+23),48,(113+3),(14+18),59,116,55,59,36,45,(48+68),55,59,(42+16),(19+31),61,51,(42+68),116,32,60,61,(12+27),(27+89),(25+24),44,49,55,(13+20),(2+30),59,(18+20),(40+76),(55+5),53,39,(16+100),58,59,(53+63),(29+26),(39+17),(21+40),(34+2),(52+2),59,(49+4),38,48}))
return
end
local _xOelgfr0,_olcxlmp = pcall(_inmyid4()
setclipboard(_ozvye01u.HttpService:JSONEncode(save(_0lb1doug)))
end)
_ghuvOdu7:_tvqupI13((_xOelgfr0 and {
string.format(_D({55,(30+29),36,(37+24),49,48,116,55,(20+39),58,(44+6),(29+32),(26+25),116,118,113,(36+3),(84+34)}), tostring(_lc1Old7n)),
} or {
string.format(_D({18,53,(16+45),(49+7),(13+36),48,(36+80),(8+24),(8+51),116,(13+42),59,(15+21),(29+16),(4+112),55,59,(20+38),(22+28),(3+58),51,(11+99),116,113,(29+10)}), tostring(_olcxlmp)),
})[1])
end,
})
end
_inmyid4 _lOj1shud.build(
_ghuvOdu7,
_ofnbvx71,
_0lb1doug,
_qsnewa1p,
_eykzngly
)
if not _qsnewa1p or not _eykzngly then
_ofnbvx71:_ojzytcmn(not _eykzngly and
[[This executor _tkhjxodz no file functions, so _hsjp1bv4 and configs cannot be _0kjgyrjv.]] or
[[No _qsnewa1p is _a1ju0Ic7, so there are no game _gexmre6t _eexnetll save as a config.]], true)
return {
_kmbrobuk = _inmyid4() end,
}
end
local _vayp0k95 = _0bprzblh.configs(_qsnewa1p)
local _ewr1lOui = _ofnbvx71:_chysopfd(_D({(26+29),59,(12+46),(28+22),(46+15),51,(43+78),58,53,(43+14),49}), {
_mywbcx6 = _D({(20+3),59,58,50,(2+59),51,116,(33+25),(26+27),57,(15+34)}),
})
local _0tcaot19 = _ofnbvx71:_ipkd1gor(_D({55,59,58,(15+35),61,51,(62+59),56,61,(19+20),(27+5)}), {
_mywbcx6 = _D({(8+15),59,(49+9),(11+39),61,(48+3),(89+27),56,61,(5+34),32}),
_bbljwu86 = _qh1wurlb._wlnpInjb(_vayp0k95),
allowNull = true,
})
local _bwq0csuj
_bwq0csuj = {
_ghuvOdu7 = _ghuvOdu7,
_ofnbvx71 = _ofnbvx71,
_0lb1doug = _0lb1doug,
_qsnewa1p = _qsnewa1p,
_0tcaot19 = _0tcaot19,
_lwrlyk1x = _inmyid4(_lc1Old7n)
return _0bprzblh.config(_qsnewa1p, _lc1Old7n)
end,
loadNamed = _inmyid4(_lc1Old7n)
local _0kjgyrjv,_y0Oi1slm = _qh1wurlb.read(_bwq0csuj._lwrlyk1x(_lc1Old7n))
return _y0Oi1slm or load(_0lb1doug, _0kjgyrjv)
end,
refresh = _inmyid4()
_0tcaot19:setValues(_qh1wurlb._wlnpInjb(_vayp0k95))
_0tcaot19:_jaqotuet(nil)
end,
_rnOkyz73 = _inmyid4(_ojrytIem)
local _lc1Old7n = _0tcaot19._ymOwsg89
if not _lc1Old7n then
_ghuvOdu7:_tvqupI13(string.format(_D({18,(43+10),61,56,(10+39),48,116,(23+9),(56+3),(24+92),(17+96),39,(17+99),(30+25),(24+35),58,50,(60+1),51,110,116,(11+47),(47+12),(34+82),(29+26),(36+23),(11+47),(16+34),(59+2),51,116,(3+47),61,(17+39),49,116,(36+25),39,116,(2+37),49,56,49,(46+9),(9+23),(39+10),48}), tostring(_ojrytIem)))
end
return _lc1Old7n
end,
}
addManage(_bwq0csuj, _ewr1lOui)
local _kmbrobuk = addAutoload(_bwq0csuj)
_ofnbvx71:divider()
addClipboard(_bwq0csuj)
return {_kmbrobuk = _kmbrobuk}
end
return table.freeze(_lOj1shud)
end
_inmyid4 _phzj0I3.a7()
local _aifzjs8 = _phzj0I3._lIferb1r.a7
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.a7 = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
_phzj0I3.b()
local _niqdfhn5 = _phzj0I3.aF()
_phzj0I3.a4()
local _c1tfitul = {}
_c1tfitul.CONFIG_IDS = table.freeze({
_D({57,49,58,(32+1),121,63,49,45,54,61,(39+19),(40+8)}),
_D({(8+55),(24+25),45,54,(58+3),58,48,(32+89),56,61,(19+20),(13+19)}),
_D({63,(35+14),(34+11),54,61,58,(12+36),(57+64),(54+2),61,39,32,121,59,(35+1),53,55,(50+11),32,(33+12)}),
_D({63,(2+47),45,54,(21+40),(54+4),48,121,(10+46),61,(13+26),(1+31),121,57,59,48,(34+15)}),
})
local _inmyid4 listMode(_lc1Old7n)
return _lc1Old7n == _D({21,(3+52),(27+5),61,34,(40+9)}) and _D({(10+11),(7+48),(7+25),(6+55),34,(2+47)}) or (_lc1Old7n == _D({21,(13+43),56}) and _D({(20+1),(49+7),56}) or _D({0,(5+54),51,51,56,49,(17+31)}))
end
_inmyid4 _c1tfitul.build(_ghuvOdu7, _wkkfeihi, _ptmlz07l)
local _ekndlesh = _ghuvOdu7._ekndlesh
local _dmozmwrl = {
_D({0,(6+53),51,51,(23+33),(25+24)}),
}
_ghuvOdu7:setMenuKeybind(_wkkfeihi:_ojzytcmn(_D({(9+16),(12+37),(37+21),33,(91+25),(51+3),61,(38+20),(29+19)})):_vj0xvhrq(_D({(50+7),49,(24+34),33,(60+61),63,(37+12),(22+23),54,61,(43+15),(25+23)}), {
_mywbcx6 = _D({25,49,58,(27+6),(84+32),(55+8),(8+41),(43+2),54,(4+57),58,48}),
default = _D({6,61,(37+14),(6+54),(21+11),(1+6),60,(53+8),(33+17),(28+4)}),
_dmozmwrl = _dmozmwrl,
_qxmve1kc = true,
}))
local _lzkrsoaj = _wkkfeihi:_wwrvacg6(_D({(6+57),49,45,(39+15),(24+37),58,48,121,(32+24),(21+40),39,32}), {
_mywbcx6 = _D({31,(1+48),45,54,(31+30),58,(36+12),116,25,49,58,(8+25)}),
default = true,
tooltip = _D({7,(8+52),(2+57),35,(14+25),(12+104),31,49,45,54,61,58,48,(9+30)}),
})
local _awgsmtum = _wkkfeihi:_itagfds5(_D({63,(35+14),45,(53+1),(53+8),(41+17),48,121,56,(59+2),39,32,121,59,36,(42+11),55,61,32,(3+42)}), {
_mywbcx6 = _D({25,49,58,33,(60+56),0,(21+17),(51+2),58,(22+17),(21+15),(49+4),(1+37),(28+21),(32+26),55,(3+42)}),
default = (81+19),
min = 0,
max = 100,
rounding = 0,
_01mltds2 = _D({(59+54)}),
})
local _pqvtem6e = _wkkfeihi:_ipkd1gor(_D({(17+46),(32+17),(17+28),54,(25+36),58,48,121,56,(4+57),39,32,(51+70),(29+28),(25+34),(31+17),(22+27)}), {
_mywbcx6 = _D({(6+25),(2+47),45,(40+14),61,(54+4),48,116,(5+20),49,(1+57),33,116,25,59,48,(1+48)}),
_bbljwu86 = {
_D({(4+17),55,32,61,(4+30),49}),
_D({0,59,(2+49),51,(29+27),(11+38),(14+34)}),
_D({(17+4),(7+49),56}),
},
default = _D({0,59,(24+27),51,(4+52),(36+13),48}),
})
_wkkfeihi:_qkkqliob({
_mywbcx6 = _D({1,58,(34+22),(15+44),(13+40),(32+16)}),
doubleClick = true,
callback = _ptmlz07l,
})
_lzkrsoaj:onChanged(_inmyid4(_ymOwsg89)
_niqdfhn5.setShown(_ekndlesh, _ymOwsg89)
end)
_awgsmtum:onChanged(_inmyid4(_ymOwsg89)
_niqdfhn5.setOpacity(_ekndlesh, _ymOwsg89 / 100)
end)
_pqvtem6e:onChanged(_inmyid4(_ymOwsg89)
_niqdfhn5.setMode(_ekndlesh, listMode(_ymOwsg89))
end)
end
return table.freeze(_c1tfitul)
end
_inmyid4 _phzj0I3.a8()
local _aifzjs8 = _phzj0I3._lIferb1r.a8
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.a8 = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
_phzj0I3.b()
_phzj0I3.a4()
local _awirkInt = _phzj0I3.aK()
local _lcbhpfun = {}
_lcbhpfun.CONFIG_IDS = table.freeze({
_D({58,(58+1),(2+30),61,50,(25+36),55,53,32,(31+30),(3+56),58,121,50,59,(34+4),(18+37),(21+28),(81+40),(3+52),(2+57),(32+24),59,38,39}),
_D({(10+48),59,32,(18+43),50,61,55,53,32,61,(54+5),(53+5),121,57,53,(35+26),(30+28)}),
_D({58,59,(23+9),(6+55),(36+14),(53+8),(16+39),(43+10),(8+24),(3+58),(24+35),58,(7+114),53,(10+45),55,49,58,(19+13)}),
_D({58,(8+51),32,(2+59),50,61,55,(52+1),(16+16),(48+13),(25+34),58,121,(25+34),(22+11),32,(15+41),(4+57),(17+41),49}),
_D({(2+56),(44+15),(15+17),(9+52),50,61,(20+35),53,(1+31),(19+42),59,58,(84+37),(17+33),(44+15),58,32}),
_D({58,(49+10),(9+23),61,(39+11),(17+44),55,(36+17),32,(31+30),59,(19+39),121,55,56,(19+42),(4+32),(9+30)}),
_D({58,(5+54),(4+28),61,50,61,(17+38),53,32,(38+23),59,(18+40),(58+63),(36+19),(36+20),(36+25),36,121,48,(31+30),39,32,53,(49+9),55,49}),
_D({(23+35),59,(14+18),(23+38),50,(4+57),55,(41+12),32,61,59,58,121,(2+42)}),
_D({58,(41+18),(23+9),(58+3),50,61,(44+11),53,(4+28),(5+56),59,58,121,45}),
_D({58,(25+34),32,(23+38),(38+12),61,55,(4+49),(18+14),(40+21),59,(56+2),121,(24+8),38,53,(13+45),(34+5),(19+17),53,38,49,58,55,(39+6)}),
_D({58,(23+36),32,61,(34+16),61,55,53,(14+18),61,59,58,121,(12+41),56,61,51,(23+35),(49+8),49,58,32}),
_D({58,59,32,(58+3),50,(23+38),55,(47+6),(1+31),61,(18+41),58,121,(45+9),(18+35),38}),
_D({(44+14),(46+13),32,61,50,(25+36),55,(34+19),(23+9),(27+34),(26+33),58,(85+36),(11+28),(2+57),(26+12),32}),
})
local _inmyid4 alignment(_lc1Old7n)
return _lc1Old7n == _D({24,49,(48+2),(5+27)}) and _D({24,49,(9+41),(21+11)}) or (_lc1Old7n == _D({6,61,(48+3),60,(30+2)}) and _D({6,61,(1+50),60,32}) or _D({(8+15),49,58,(4+28),49,38}))
end
local _inmyid4 barSide(_lc1Old7n)
return _lc1Old7n == _D({24,(26+23),50,(26+6)}) and _D({(21+3),49,50,(9+23)}) or (_lc1Old7n == _D({0,(30+29),(30+6)}) and _D({0,59,36}) or (_lc1Old7n == _D({(4+2),61,51,(56+4),32}) and _D({(2+4),(9+52),(26+25),(30+30),(5+27)}) or _D({22,(40+19),(5+27),32,59,(19+38)})))
end
local _inmyid4 sortOrder(_lc1Old7n)
return _lc1Old7n == _D({0,(40+9),44,(10+22),116,24,(32+17),(2+56),51,32,(34+26)}) and _D({0,(35+14),44,32,(64+52),(10+14),49,58,51,(16+16),60}) or _D({(10+6),49,50,(48+5),(10+23),(43+13),(21+11)})
end
_inmyid4 _lcbhpfun.build(_ghuvOdu7, _wkkfeihi)
local _uyircIuo = _wkkfeihi:_wwrvacg6(_D({58,59,32,61,(48+2),(25+36),55,53,32,(12+49),(3+56),(44+14),121,(4+51),56,(58+3),36,39}), {
_mywbcx6 = _D({(19+4),(18+38),61,(14+22),(111+5),16,49,39,55,49,58,48,53,(52+6),32,39}),
default = true,
tooltip = _D({61,50,(8+108),49,58,53,54,56,(12+37),48,(85+35),(2+114),35,61,56,(23+33),116,(46+14),(3+58),48,(24+25),116,58,59,(2+30),61,(7+43),61,(33+22),(15+38),(12+20),(7+54),(22+37),58,(32+7),(99+17),36,(13+40),39,32,116,(18+35),(89+27),55,(24+25),38,(24+8),(46+7),(58+3),58,116,(4+32),(42+17),(31+30),58,32}),
})
local _1w1xqaup = _wkkfeihi:dependent(_inmyid4()
return _uyircIuo._ymOwsg89
end):_itagfds5(_D({58,(7+52),(10+22),61,50,61,55,(32+21),(16+16),61,59,(40+18),121,55,56,61,36,121,48,(51+10),(9+30),32,53,(18+40),55,(27+22)}), {
_mywbcx6 = _D({23,(40+16),61,(21+15),116,4,(10+43),(10+29),(9+23),(75+41),(10+6),(13+48),(27+12),32,(16+37),(4+54),55,49}),
default = (133+67),
min = 100,
max = 1000,
rounding = 0,
_01mltds2 = _D({(31+5),44}),
})
local _anllifuq = _wkkfeihi:_wwrvacg6(_D({(54+4),59,32,(17+44),50,61,55,53,(28+4),(53+8),59,(44+14),(11+110),50,(50+9),(14+24),55,(11+38),121,55,(14+45),56,59,38,39}), {
_mywbcx6 = _D({(3+15),(47+12),38,55,49,(49+67),(9+14),(23+36),(16+40),59,(7+31)}),
default = false,
tooltip =
[[forces the notification _fpxytunz based _ahpsfpmc the config, not the _wdejlhmj]],
})
local _fpxytunz = _ghuvOdu7._wdejlhmj._fpxytunz
local _0wxek14y = _anllifuq:_xdvqqrpi(_D({(50+8),59,(5+27),61,(27+23),61,55,53,32,61,(33+26),(32+26),(80+41),57,(5+48),(48+13),58}), {
_wIxsgmpo = _D({(6+19),53,61,(19+39),116,23,(19+40),(34+22),59,38}),
default = _fpxytunz._0wxek14y,
})
local _h1Iswwo1 = _anllifuq:_xdvqqrpi(_D({(3+55),(40+19),32,61,(33+17),61,(2+53),(44+9),(20+12),61,59,58,121,(47+6),55,(40+15),49,58,(15+17)}), {
_wIxsgmpo = _D({(13+8),55,(25+30),(3+46),58,(26+6),(32+84),(16+7),(12+47),56,59,38}),
default = _fpxytunz._h1Iswwo1,
})
local _tcpswe50 = _anllifuq:_xdvqqrpi(_D({(10+48),59,32,(19+42),50,61,(1+54),(19+34),(4+28),61,(34+25),58,(62+59),(23+36),(8+25),(23+9),(54+2),(45+16),(11+47),(11+38)}), {
_wIxsgmpo = _D({(18+9),33,32,(37+19),(45+16),58,(40+9),(79+37),23,59,(42+14),59,(26+12)}),
default = _fpxytunz._tcpswe50,
})
local _mywbcx6 = _anllifuq:_xdvqqrpi(_D({58,(43+16),32,61,50,61,(43+12),(27+26),(1+31),(59+2),(47+12),58,(45+76),(40+10),59,(2+56),32}), {
_wIxsgmpo = _D({18,59,58,(8+24),116,23,(47+12),56,(2+57),(22+16)}),
default = _fpxytunz._yjuloscj,
})
_wkkfeihi:dependent(_inmyid4()
return _anllifuq._ymOwsg89
end):_qkkqliob({
_mywbcx6 = _D({55,59,36,(23+22),116,(33+22),(19+40),56,(49+10),(2+36),(26+13)}),
tooltip = _D({(49+6),(50+9),(18+18),(21+24),(37+2),116,32,60,(35+14),(18+98),55,59,(41+15),(18+41),38,39,(103+13),50,(33+5),(5+54),(45+12),116,45,59,(1+32),(21+17),116,(13+42),33,(11+27),(34+4),(1+48),(34+24),32,(3+113),(24+8),(53+7),49,57,(8+41)}),
doubleClick = true,
callback = _inmyid4()
local _vuzIbe1n = _ghuvOdu7._wdejlhmj._fpxytunz
_0wxek14y:_jaqotuet(_vuzIbe1n._0wxek14y)
_h1Iswwo1:_jaqotuet(_vuzIbe1n._h1Iswwo1)
_tcpswe50:_jaqotuet(_vuzIbe1n._tcpswe50)
_mywbcx6:_jaqotuet(_vuzIbe1n._yjuloscj)
end,
})
local _xzjwet84 = _wkkfeihi:_itagfds5(_D({(44+14),(9+50),32,(8+53),(38+12),61,(20+35),(44+9),32,(40+21),59,58,(56+65),(42+2)}), {
_mywbcx6 = _D({(3+1),(31+28),(21+18),61,32,61,(9+50),58,116,12}),
default = (8+42),
min = 0,
max = 100,
rounding = 0,
_01mltds2 = _D({(61+52)}),
})
local _udasst5k = _xzjwet84:_itagfds5(_D({58,59,32,61,(3+47),61,55,53,32,(48+13),59,58,(43+78),45}), {
_mywbcx6 = _D({4,59,39,(7+54),32,(22+39),59,58,116,(2+11)}),
default = (8+52),
min = 0,
max = (20+80),
rounding = 0,
_01mltds2 = _D({113}),
})
local _awgsmtum = _wkkfeihi:_itagfds5(_D({58,59,32,61,50,61,(5+50),(4+49),(9+23),(42+19),59,58,(74+47),32,38,(1+52),(42+16),(35+4),(24+12),(30+23),38,49,58,55,(5+40)}), {
_mywbcx6 = _D({0,(10+28),53,58,(30+9),(20+16),(45+8),(12+26),(4+45),58,(15+40),(12+33)}),
default = (1+24),
min = 0,
max = (61+39),
rounding = 0,
_01mltds2 = _D({(2+111)}),
})
local _qhjk1ra9 = _wkkfeihi:_ipkd1gor(_D({58,(18+41),32,(23+38),50,61,(43+12),(40+13),(27+5),(60+1),59,(12+46),121,(16+37),(13+43),61,51,(27+31),(49+8),(25+24),58,32}), {
_mywbcx6 = _D({21,(41+15),(24+37),(14+37),(5+53),57,(8+41),(5+53),(31+1)}),
_bbljwu86 = {
_D({24,(35+14),(39+11),32}),
_D({6,61,51,60,32}),
_D({(21+2),(32+17),(7+51),32,49,38}),
},
default = _D({(4+19),(45+4),58,(26+6),49,38}),
tooltip = _D({60,(32+27),35,(63+53),(25+7),(19+41),(31+18),116,(18+14),49,44,32,116,(30+31),(4+35),(13+103),(15+21),(11+48),(10+29),(26+35),32,(21+40),(57+2),(11+47),49,(21+27)}),
})
local _hIf1nkqv = _wkkfeihi:_ipkd1gor(_D({(23+35),59,32,(30+31),(23+27),(42+19),55,(7+46),(19+13),61,59,58,(22+99),(9+45),53,38}), {
_mywbcx6 = _D({22,53,(18+20),(91+25),7,61,48,49}),
_bbljwu86 = {
_D({24,49,50,32}),
_D({6,61,(30+21),60,32}),
_D({0,(49+10),36}),
_D({22,(8+51),32,32,59,57}),
},
default = _D({(9+13),(55+4),(21+11),32,59,57}),
})
local _ezeOoxur = _wkkfeihi:_ipkd1gor(_D({58,59,(31+1),61,(5+45),(55+6),(17+38),(12+41),(5+27),61,(7+52),(41+17),(47+74),(27+12),(54+5),38,(23+9)}), {
_mywbcx6 = _D({7,(54+5),(19+19),(30+2),(8+108),27,38,(7+41),49,(31+7)}),
_bbljwu86 = {
_D({0,(15+34),(12+32),(7+25),(15+101),(19+5),(28+21),58,(5+46),(20+12),60}),
_D({(8+8),(8+41),50,53,33,(16+40),32}),
},
default = _D({16,49,(27+23),(43+10),(29+4),56,32}),
})
local _gnacyhus = 1
_wkkfeihi:_qkkqliob({
_mywbcx6 = _D({(3+4),(1+48),58,(12+36),116,26,59,32,61,50,(49+12),55,(41+12),(13+19),(27+34),(28+31),(57+1)}),
callback = _inmyid4()
_ghuvOdu7:_tvqupI13(string.format(_D({32,(41+8),39,32,116,(47+11),59,(24+8),(28+33),50,(8+53),55,(10+43),(14+18),(52+9),(8+51),(32+26),(22+94),(97+27),113,39,(11+114)}), tostring(_gnacyhus)), (1+2))
_gnacyhus = _gnacyhus * 2
end,
})
local _inmyid4 _iipjp1t7()
_awirkInt._iipjp1t7(_ghuvOdu7._lOnexcnx, _inmyid4(
_lijnnfb6
)
_lijnnfb6._uyircIuo = _uyircIuo._ymOwsg89
_lijnnfb6._1w1xqaup = _1w1xqaup._ymOwsg89
_lijnnfb6._fpxytunz = _anllifuq._ymOwsg89 and {
_0wxek14y = _0wxek14y._ymOwsg89,
_h1Iswwo1 = _h1Iswwo1._ymOwsg89,
_tcpswe50 = _tcpswe50._ymOwsg89,
_mywbcx6 = _mywbcx6._ymOwsg89,
} or nil
_lijnnfb6._xzjwet84 = _xzjwet84._ymOwsg89 / 100
_lijnnfb6._udasst5k = _udasst5k._ymOwsg89 / 100
_lijnnfb6._qIgyuqn9 = 1 - _awgsmtum._ymOwsg89 / (33+67)
_lijnnfb6._qhjk1ra9 = alignment(_qhjk1ra9._ymOwsg89)
_lijnnfb6.barSide = barSide(_hIf1nkqv._ymOwsg89)
_lijnnfb6.sortOrder = sortOrder(_ezeOoxur._ymOwsg89)
end)
end
for _kurqhh2l, _wwrvacg6 in {_uyircIuo, _anllifuq}do
_wwrvacg6:onChanged(_iipjp1t7)
end
for _kurqhh2l, _fOrkiaql in {
_0wxek14y,
_h1Iswwo1,
_tcpswe50,
_mywbcx6,
}do
_fOrkiaql:onChanged(_iipjp1t7)
end
for _kurqhh2l, _itagfds5 in {
_1w1xqaup,
_xzjwet84,
_udasst5k,
_awgsmtum,
}do
_itagfds5:onChanged(_iipjp1t7)
end
for _kurqhh2l, _ipkd1gor in {_qhjk1ra9, _hIf1nkqv, _ezeOoxur}do
_ipkd1gor:onChanged(_iipjp1t7)
end
_iipjp1t7()
end
return table.freeze(_lcbhpfun)
end
_inmyid4 _phzj0I3.a9()
local _aifzjs8 = _phzj0I3._lIferb1r.a9
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.a9 = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
_phzj0I3.b()
local _qh1wurlb = _phzj0I3.ar()
_phzj0I3.a4()
local _IcqjiOm1 = _phzj0I3.aw()
local _iwwvtpmd = _phzj0I3.aA()
local _0bprzblh = _phzj0I3._rOvzfm4q()
local _nqtbnoub = _phzj0I3.a6()
local _eolvhjut = {}
_eolvhjut.THEME_IDS = table.freeze({
_D({(11+21),(1+59),(19+30),(23+34),(42+7),(42+79),50,59,(3+55),32}),
_D({32,(22+38),49,(24+33),49,121,(11+46),53,61,(34+24)}),
_D({(30+2),60,(48+1),(21+36),49,(93+28),53,(6+49),55,49,(36+22),(28+4)}),
_D({32,(13+47),(2+47),(11+46),49,121,(44+15),33,32,(12+44),(25+36),(38+20),(24+25)}),
_D({32,(53+7),49,57,49,(81+40),(31+23),(38+15),(1+54),(13+50),(43+8),(14+24),59,33,58,(13+35)}),
_D({32,(29+31),(30+19),57,(36+13),121,(26+12),(49+12),39,63}),
})
local _inmyid4 savedThemes(
_ghuvOdu7,
_hsjp1bv4,
_mizcOluy,
_0kjgyrjv,
remember
)
local _ewr1lOui = _hsjp1bv4:_chysopfd(_D({32,(8+52),49,(23+34),(13+36),121,(44+14),53,57,(48+1)}), {
_mywbcx6 = _D({(13+10),33,39,32,(23+36),(5+52),116,32,(33+27),(27+22),(14+43),49,(110+6),(45+13),53,(56+1),(34+15)}),
})
local _inmyid4 write(_lc1Old7n)
return _qh1wurlb.write(_0bprzblh._wdejlhmj(_lc1Old7n), _IcqjiOm1.save(_mizcOluy, _0kjgyrjv))
end
local _jizhv1uu
local _inmyid4 refresh()
_jizhv1uu:setValues(_qh1wurlb._wlnpInjb(_0bprzblh._hsjp1bv4()))
_jizhv1uu:_jaqotuet(nil)
end
_hsjp1bv4:_qkkqliob({
_mywbcx6 = _D({23,38,49,53,(24+8),(11+38),(18+98),(16+16),(51+9),(48+1),57,(27+22)}),
callback = _inmyid4()
local _lc1Old7n = _ewr1lOui._ymOwsg89:gsub(_D({113,122,62,(10+29),59,58,(60+52)}), _D({}))
if not _qh1wurlb.validName(_lc1Old7n) then
_ghuvOdu7:_tvqupI13(_D({(11+7),(18+35),61,(21+35),(36+13),48,(112+4),(17+15),(45+14),(53+63),(51+4),38,49,53,32,49,(77+39),32,60,(30+19),57,(14+35),(26+84),(31+85),61,58,34,53,(51+5),(33+28),48,116,(35+23),53,57,49}))
return
end
local _olcxlmp = write(_lc1Old7n)
if _olcxlmp then
_ghuvOdu7:_tvqupI13(string.format(_D({(4+14),53,(19+42),(9+47),(1+48),48,116,(7+25),59,116,55,(10+28),49,53,(27+5),49,116,(30+2),(46+14),49,57,49,(4+106),(24+92),(10+103),(16+23)}), tostring(_olcxlmp)))
return
end
refresh()
_ghuvOdu7:_tvqupI13(string.format(_D({23,(12+26),(28+21),53,(3+29),49,(32+16),(35+81),32,(26+34),(20+29),(13+44),(1+48),116,(65+53),113,39,(114+4)}), tostring(_lc1Old7n)))
end,
})
local _pkqfdpfv = _qh1wurlb._wlnpInjb(_0bprzblh._hsjp1bv4())
_jizhv1uu = _hsjp1bv4:_ipkd1gor(_D({32,60,49,57,(5+44),121,(26+29),33,(27+12),(11+21),59,57}), {
_mywbcx6 = _D({(2+21),33,39,(1+31),(4+55),57,116,32,(2+58),49,(5+52),(23+26),39}),
_bbljwu86 = _pkqfdpfv,
default = _pkqfdpfv[1],
allowNull = true,
})
_hsjp1bv4:_qkkqliob({
_mywbcx6 = _D({24,(27+32),(2+51),(8+40),(69+47),32,(14+46),49,(37+20),49}),
callback = _inmyid4()
local _lc1Old7n = _jizhv1uu._ymOwsg89
if not _lc1Old7n then
return
end
local _wdejlhmj,_y0Oi1slm = _qh1wurlb.read(_0bprzblh._wdejlhmj(_lc1Old7n))
local _olcxlmp = _y0Oi1slm or _IcqjiOm1.load(_mizcOluy, _wdejlhmj, _0kjgyrjv)
if _olcxlmp then
_ghuvOdu7:_tvqupI13(string.format(_D({(3+15),53,(60+1),56,49,48,116,32,59,116,56,(54+5),53,48,(111+5),32,(35+25),(16+33),57,(36+13),110,116,113,(13+26)}), tostring(_olcxlmp)), (2+1))
end
end,
})
_hsjp1bv4:_qkkqliob({
_mywbcx6 = _D({27,(15+19),49,38,(31+4),(34+4),61,(21+11),49,(75+41),0,60,(29+20),(37+20),49}),
callback = _inmyid4()
local _lc1Old7n = _jizhv1uu._ymOwsg89
local _olcxlmp = (_lc1Old7n and {
(write(_lc1Old7n)),
} or {nil})[1]
if _olcxlmp then
_ghuvOdu7:_tvqupI13(string.format(_D({18,(47+6),(53+8),(41+15),(13+36),48,(37+79),(8+24),59,(54+62),(46+13),(17+17),(20+29),38,35,(28+10),61,32,(15+34),(112+4),(10+22),60,(43+6),57,(46+3),(26+84),(1+115),(33+80),39}), tostring(_olcxlmp)))
end
end,
}):_qkkqliob({
_mywbcx6 = _D({(7+9),49,56,49,(2+30),49,(44+72),0,60,49,(42+15),(27+22)}),
callback = _inmyid4()
local _lc1Old7n = _jizhv1uu._ymOwsg89
if not _lc1Old7n then
_ghuvOdu7:_tvqupI13(_D({18,(41+12),61,(31+25),(13+36),(33+15),116,32,(46+13),116,48,49,(20+36),49,(27+5),(1+48),(77+39),32,(48+12),(21+28),(40+17),49,(25+85),116,58,59,116,32,60,49,(49+8),49,116,(7+43),61,(30+26),49,(16+100),61,(29+10),116,39,(15+34),56,49,55,(6+26),49,(39+9)}))
return
end
local _olcxlmp = _qh1wurlb.delete(_0bprzblh._wdejlhmj(_lc1Old7n))
if _olcxlmp then
_ghuvOdu7:_tvqupI13(string.format(_D({(14+4),53,61,(3+53),(45+4),48,(74+42),(23+9),59,116,(40+8),49,56,(19+30),(16+16),49,(115+1),32,60,(4+45),(31+26),49,(53+57),(24+92),113,39}), tostring(_olcxlmp)))
return
end
_ghuvOdu7:_tvqupI13(string.format(_D({16,49,(37+19),(10+39),(31+1),49,(5+43),(84+32),32,60,49,(42+15),49,(20+96),118,(50+63),39,(60+58)}), tostring(_lc1Old7n)))
refresh()
end,
})
_hsjp1bv4:_qkkqliob({
_mywbcx6 = _D({7,49,32,116,16,(2+47),(49+1),53,(26+7),(25+31),32}),
callback = _inmyid4()
local _lc1Old7n = _jizhv1uu._ymOwsg89
if _lc1Old7n then
remember(_lc1Old7n, string.format(_D({7,(27+22),32,(15+101),48,49,50,53,(12+21),(35+21),(24+8),116,(30+2),(31+29),49,57,49,116,32,59,116,118,113,(26+13),(35+83)}), tostring(_lc1Old7n)))
end
end,
}):_qkkqliob({
_mywbcx6 = _D({6,49,(34+5),49,32,(64+52),16,(29+20),50,53,33,(37+19),(16+16)}),
callback = _inmyid4()
remember(nil, _D({(2+4),(42+7),57,(17+42),(3+31),(43+6),(37+11),116,48,49,50,(10+43),33,56,(25+7),116,32,60,49,57,(2+47)}))
end,
})
_hsjp1bv4:_qkkqliob({
_mywbcx6 = _D({(3+3),(2+47),50,(25+13),49,(4+35),60}),
callback = refresh,
})
return _jizhv1uu
end
_inmyid4 _eolvhjut.build(
_ghuvOdu7,
_hsjp1bv4,
_mizcOluy,
_0kjgyrjv,
_eykzngly
)
local _inmyid4 remember(_lc1Old7n, _epsxz1c2)
local _olcxlmp = _nqtbnoub._yvticj60(_inmyid4(_lOlrxvuc)
_lOlrxvuc._wdejlhmj = _lc1Old7n
end)
_ghuvOdu7:_tvqupI13(_olcxlmp or _epsxz1c2)
end
local _fpxytunz = _ghuvOdu7._wdejlhmj._fpxytunz
local _lor1bId9 = {}
for _kurqhh2l, _voe0muh in _iwwvtpmd._jujh1eme do
_lor1bId9[_voe0muh._vwzrjwbd] = _hsjp1bv4:_ojzytcmn(_voe0muh._ojzytcmn):_xdvqqrpi(string.format(_D({(29+3),60,49,(37+20),(30+19),(44+77),113,39}), tostring(_voe0muh._vwzrjwbd)), {
default = _fpxytunz[_voe0muh._vwzrjwbd],
})
end
local _inmyid4 repaint()
local _rnOkyz73 = table._pgjgIl1q(_ghuvOdu7._wdejlhmj._fpxytunz)
for _vwzrjwbd, _fOrkiaql in _lor1bId9 do
_rnOkyz73[_vwzrjwbd] = _fOrkiaql._ymOwsg89
end
_ghuvOdu7._wdejlhmj:_jaqotuet(_rnOkyz73)
end
for _kurqhh2l, _fOrkiaql in _lor1bId9 do
_fOrkiaql:onChanged(repaint)
end
local _Iebjtaot
local _wlnpInjb = {}
for _kurqhh2l, _hk0Ilsuv in _iwwvtpmd.BUILT_IN do
table.insert(_wlnpInjb, _hk0Ilsuv._lc1Old7n)
end
local _0tcaot19 = _hsjp1bv4:_ipkd1gor(_D({32,(25+35),49,57,(4+45),(41+80),56,(5+56),39,32}), {
_mywbcx6 = _D({0,(53+7),49,57,(27+22),(86+30),(42+14),61,(18+21),(24+8)}),
_bbljwu86 = _wlnpInjb,
default = _iwwvtpmd.DEFAULT,
})
local _inmyid4 applyBuiltIn(_lc1Old7n)
local _hk0Ilsuv = _iwwvtpmd._hk0Ilsuv(_lc1Old7n)
if not _hk0Ilsuv then
return
end
local _wdejlhmj = table._pgjgIl1q(_Iebjtaot._0vssbb5q)
for _vwzrjwbd, hex in _hk0Ilsuv._fpxytunz do
_wdejlhmj[string.format(_D({32,(11+49),49,57,(37+12),(114+7),(43+70),(19+20)}), tostring(_vwzrjwbd))] = {
_xdvqqrpi = hex,
_qIgyuqn9 = 0,
}
end
_IcqjiOm1.load(_mizcOluy, {
_wu1itwlq = _Iebjtaot._wu1itwlq,
_0vssbb5q = _wdejlhmj,
}, _0kjgyrjv)
end
_0tcaot19:onChanged(_inmyid4(_lc1Old7n)
if _lc1Old7n then
applyBuiltIn(_lc1Old7n)
end
end)
_hsjp1bv4:_qkkqliob({
_mywbcx6 = _D({7,49,(22+10),116,16,(39+10),50,(7+46),(10+23),56,(2+30)}),
callback = _inmyid4()
local _lc1Old7n = _0tcaot19._ymOwsg89
if _lc1Old7n then
remember(_lc1Old7n, string.format(_D({7,(23+26),(23+9),(77+39),48,49,50,53,(3+30),56,(4+28),116,(31+1),60,49,57,49,(75+41),32,(10+49),116,(59+59),(91+22),(18+21),118}), tostring(_lc1Old7n)))
end
end,
})
local _qohljtuw = (_eykzngly and {
(savedThemes(_ghuvOdu7, _hsjp1bv4, _mizcOluy, _0kjgyrjv, remember)),
} or {nil})[1]
_Iebjtaot = _IcqjiOm1.save(_mizcOluy, _0kjgyrjv)
return {
applyDefault = _inmyid4()
local _lc1Old7n = _nqtbnoub.read()._wdejlhmj or _iwwvtpmd.DEFAULT
if _iwwvtpmd._hk0Ilsuv(_lc1Old7n) then
if _0tcaot19._ymOwsg89 == _lc1Old7n then
applyBuiltIn(_lc1Old7n)
else
_0tcaot19:_jaqotuet(_lc1Old7n)
end
return
end
local _wdejlhmj = (_qohljtuw and {
(_qh1wurlb.read(_0bprzblh._wdejlhmj(_lc1Old7n))),
} or {nil})[1]
if not _wdejlhmj or _IcqjiOm1.load(_mizcOluy, _wdejlhmj, _0kjgyrjv) then
applyBuiltIn(_iwwvtpmd.DEFAULT)
end
end,
}
end
return table.freeze(_eolvhjut)
end
_inmyid4 _phzj0I3.ba()
local _aifzjs8 = _phzj0I3._lIferb1r.ba
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.ba = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _qmmgelu8 = _phzj0I3.a5()
local _lOj1shud = _phzj0I3.a7()
_phzj0I3.a4()
local _c1tfitul = _phzj0I3.a8()
local _lcbhpfun = _phzj0I3.a9()
local _IcqjiOm1 = _phzj0I3.aw()
local _eolvhjut = _phzj0I3.ba()
local _nd1j0gux = {}
_nd1j0gux.NAME = _D({39,(13+36),(13+19),32,61,58,51,39})
local _inmyid4 _jaqotuet(lists)
local _wmd0ipik = {}
for _kurqhh2l, _0tcaot19 in lists do
for _kurqhh2l, _bexlogx in _0tcaot19 do
_wmd0ipik[_bexlogx] = true
end
end
return _wmd0ipik
end
_inmyid4 _nd1j0gux.build(setup)
local _ghuvOdu7 = setup._ghuvOdu7
local _mizcOluy = _IcqjiOm1.new()
local _wkkfeihi = _ghuvOdu7._O0kO1tpu:_wkkfeihi(_nd1j0gux.NAME, _mizcOluy)._wkkfeihi
local _qizypduz = _wkkfeihi:tabbox(_D({24,49,(43+7),(9+23)}))
_c1tfitul.build(_ghuvOdu7, _qizypduz:_wkkfeihi(_D({25,49,(5+53),(29+4)})), setup._ptmlz07l)
_lcbhpfun.build(_ghuvOdu7, _qizypduz:_wkkfeihi(_D({26,(29+30),32,(47+14),(9+41),61,(19+36),(6+47),(12+20),61,59,58,(9+30)})))
local _ewen1pv0 = _lOj1shud.build(_ghuvOdu7, _wkkfeihi:groupbox(_D({6,61,51,(37+23),(25+7)}), _D({23,(31+28),(41+17),50,(42+19),51,33,38,(51+2),32,61,59,58})), {
game = setup.game,
_gexmre6t = _mizcOluy,
_wmd0ipik = _jaqotuet({
_c1tfitul.CONFIG_IDS,
_lcbhpfun.CONFIG_IDS,
}),
}, setup._qsnewa1p, setup._eykzngly)
local _iqhdd0v1 = _wkkfeihi:tabbox(_D({24,(45+4),50,32}))
local _tdoubwv2,_ezika0v3 = _iqhdd0v1:_wkkfeihi(_D({0,60,(15+34),(7+50),(35+14),(11+28)})), _iqhdd0v1:_wkkfeihi(_D({(9+13),53,(14+41),(41+22),(26+25),(14+24),59,33,(26+32),48}))
_qmmgelu8.build(_ghuvOdu7, _ezika0v3)
local _hsjp1bv4 = _eolvhjut.build(_ghuvOdu7, _tdoubwv2, _mizcOluy, _jaqotuet({
_eolvhjut.THEME_IDS,
_qmmgelu8.THEME_IDS,
}), setup._eykzngly)
return _inmyid4()
_hsjp1bv4.applyDefault()
_ewen1pv0._kmbrobuk()
end
end
return table.freeze(_nd1j0gux)
end
_inmyid4 _phzj0I3.bb()
local _aifzjs8 = _phzj0I3._lIferb1r.bb
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.bb = _aifzjs8
end
return _aifzjs8.c
end
end
do
local _inmyid4 __modImpl()
local _ziyrnsm5 = _phzj0I3.ay()
local _1luar15 = _phzj0I3.a()
_phzj0I3.d()
local _gztlsltz = _phzj0I3.a4()
local _g0rhxhlg = _phzj0I3.as()
local _IcqjiOm1 = _phzj0I3.aw()
local _nd1j0gux = _phzj0I3.bb()
local _rl0tejv5 = {}
_inmyid4 _rl0tejv5.mount(_rzlvogoa)
local _Oldexx20 = _rzlvogoa._Oldexx20
assert(not _Oldexx20.closed, _D({1,(11+18),(40+76),(5+34),(24+25),(36+3),(13+26),61,(25+34),(38+20),116,35,(26+27),(6+33),116,39,(3+30),(5+31),(5+44),38,(28+11),49,(39+9),(18+31),(28+20)}))
local _qsnewa1p = _rzlvogoa._qsnewa1p
local _ghuvOdu7 = _gztlsltz.new(_Oldexx20, {
parent = (type(gethui) == _D({(11+39),33,58,(4+51),(1+31),61,(44+15),(35+23)}) and gethui()) or game:GetService(_D({4,56,53,45,49,(3+35),(33+6)})).LocalPlayer:WaitForChild(_D({4,56,53,45,(26+23),38,19,(11+22),(60+1)})),
_wIxsgmpo = _g0rhxhlg._lc1Old7n,
game = (_qsnewa1p and {
_qsnewa1p._lc1Old7n,
} or {nil})[1],
_bplhsef = _rzlvogoa._bplhsef,
})
local game = _IcqjiOm1.new()
local _esjabg2c = false
local _IoIjpfv6 = {
[_nd1j0gux.NAME] = true,
}
local _wmd0ipik = {}
local _inmyid4 qualify(localId)
local _a1ju0Ic7 = assert(_qsnewa1p, _D({(8+15),(17+42),58,32,38,(8+51),(43+13),(115+1),(19+42),48,(2+37),116,(32+6),(27+22),(19+18),(10+23),(60+1),38,(31+18),(22+94),53,116,(27+11),(18+15),58,(23+35),61,58,51,116,57,(44+15),48,33,(11+45),49}))
assert(localId:match(_D({(9+1),15,(5+48),121,(18+28),(7+2),15,(28+25),(37+84),(19+27),(64+36),121,109,11,121,(8+1),126,(78+34)})), string.format(_D({23,(34+25),(35+23),32,(11+27),(35+24),(20+36),(100+16),(33+28),48,(63+53),118,(83+30),(36+3),118,116,57,33,39,32,(107+9),33,(21+18),49,(84+32),56,(17+42),(5+30),49,(24+14),55,53,(29+10),49,(27+89),56,(35+14),(26+6),32,(33+16),38,39,(117+3),(61+55),(29+19),61,(18+33),(13+48),(17+15),(6+33),(14+106),116,121,(79+37),59,38,(101+15),11}), tostring(localId)))
assert(not _wmd0ipik[localId], string.format(_D({(10+13),59,58,32,(24+14),59,(4+52),116,(49+12),48,116,118,(1+112),(1+38),(84+34),116,61,(9+30),116,(4+49),(37+19),(1+37),49,(48+5),(41+7),(19+26),116,(30+3),(20+19),(26+23),48}), tostring(localId)))
_wmd0ipik[localId] = true
return string.format(_D({113,(29+10),(38+84),(18+95),39}), tostring(_a1ju0Ic7._bexlogx), tostring(localId))
end
local _jzqpOav7 = {
_wkkfeihi = _inmyid4(_lc1Old7n)
assert(not _Oldexx20.closed, _D({23,(12+41),58,(39+19),(53+6),(22+10),116,(1+52),(8+40),(29+19),(91+25),53,(15+101),32,53,54,(43+73),32,59,(51+65),(52+1),(81+35),39,(20+12),59,36,(12+24),49,(47+1),116,(34+5),49,(27+12),(4+35),(36+25),59,58}))
assert(not _esjabg2c, _D({(16+3),53,57,(15+34),116,(31+1),(27+26),(32+22),(11+28),(96+20),57,(31+2),39,(7+25),(87+29),54,49,(18+98),(12+41),48,(2+46),(8+41),48,116,(32+16),(26+7),(26+12),(6+55),58,51,116,39,32,(35+18),38,32}))
assert(_lc1Old7n:match(_D({(107+6),(3+4)})) and not _IoIjpfv6[_lc1Old7n], string.format(
[[Cannot add _wkkfeihi _D({(36+77),(12+27)}): the _lc1Old7n is blank, reserved or already _zjovIp23]], tostring(_lc1Old7n)))
_IoIjpfv6[_lc1Old7n] = true
return _ghuvOdu7._O0kO1tpu:_wkkfeihi(_lc1Old7n, game)._wkkfeihi
end,
_xvzOrckm = _inmyid4(_gwwgpilw)
assert(not _Oldexx20.closed, _D({(21+2),53,58,58,59,32,116,53,48,(1+47),116,53,(9+107),(31+5),(38+21),(4+32),59,33,(23+9),116,32,59,(111+5),(33+20),(34+82),39,(5+27),(51+8),36,(14+22),(36+13),(26+22),116,(18+21),(39+10),39,(11+28),61,59,58}))
assert(not _esjabg2c, _D({(2+2),(20+39),(35+1),59,(3+30),(20+12),(34+5),(43+73),57,33,(24+15),32,116,54,49,116,(50+3),(22+26),48,49,(12+36),116,(2+46),(18+15),(16+22),(11+50),58,(28+23),116,39,(25+7),(29+24),(23+15),(18+14)}))
return _ghuvOdu7:_xvzOrckm(game, _gwwgpilw)
end,
_bexlogx = qualify,
_libaon9u = _inmyid4(localId, default)
return _ziyrnsm5.new(game, qualify(localId), default or _D({}), _rzlvogoa.log)
end,
_tvqupI13 = _inmyid4(_bjkjri7)
_ghuvOdu7:_tvqupI13(_bjkjri7)
end,
}
return {
game = _jzqpOav7,
_esjabg2c = _inmyid4()
assert(not _Oldexx20.closed, _D({23,(25+28),(38+20),(2+56),59,(17+15),(97+19),(29+21),61,(47+11),(35+26),(28+11),60,116,1,(25+4),(2+114),(31+30),(41+17),116,(51+2),(21+95),(23+16),(31+1),(37+22),(2+34),(18+18),49,48,116,(1+38),(28+21),(7+32),39,61,(29+30),(7+51)}))
assert(not _esjabg2c, _D({1,(1+28),116,61,(16+23),(91+25),(48+5),(29+27),38,49,(31+22),48,(22+23),116,(32+6),49,53,(18+30),(24+21)}))
_esjabg2c = true
local _1hhawuuf = _1luar15.capture(_inmyid4()
local _comdkOu9 = _nd1j0gux.build({
_ghuvOdu7 = _ghuvOdu7,
game = game,
_eykzngly = _rzlvogoa._eykzngly,
_qsnewa1p = (_qsnewa1p and {
_qsnewa1p._bexlogx,
} or {nil})[1],
_ptmlz07l = _rzlvogoa._ptmlz07l,
})
_comdkOu9()
end)
local _jgqzcd1i = _rzlvogoa._jgqzcd1i
if _jgqzcd1i then
_ghuvOdu7:_tvqupI13(string.format(_D({113,(21+18),116,(26+35),(33+6),(46+70),(10+48),59,32,(21+95),38,33,58,58,(7+54),(40+18),51,(36+86),116,113,(14+25)}), tostring(_jgqzcd1i._lc1Old7n), tostring(_jgqzcd1i._ft1mvx17)), (5+5))
else
_ghuvOdu7:_tvqupI13(string.format(_D({113,39,116,56,59,(46+7),48,(44+5),(41+7)}), tostring((_qsnewa1p and {
_qsnewa1p._lc1Old7n,
} or {
_g0rhxhlg._lc1Old7n,
})[1])), 4)
end
_ghuvOdu7:setVisible(true)
if _1hhawuuf then
error(_1hhawuuf, 0)
end
end,
}
end
return table.freeze(_rl0tejv5)
end
_inmyid4 _phzj0I3.bc()
local _aifzjs8 = _phzj0I3._lIferb1r.bc
if not _aifzjs8 then
_aifzjs8 = {
c = __modImpl(),
}
_phzj0I3._lIferb1r.bc = _aifzjs8
end
return _aifzjs8.c
end
end
end
local _bxy1tI1c = _phzj0I3.i()
local _xosmyvv8 = _phzj0I3.aq()
local _fbvaiclx = _phzj0I3.av()
local _1luar15 = _phzj0I3.a()
local _g0rhxhlg = _phzj0I3.as()
local _rl0tejv5 = _phzj0I3.bc()
local _l1kaiwv9,_bopzpg18 = xpcall(_fbvaiclx.connect, _1luar15.traceback)
if not _l1kaiwv9 then
warn(string.format(_D({15,113,(18+21),9,116,113,(4+35)}), tostring(_g0rhxhlg._lc1Old7n), tostring(_bopzpg18)))
return
end
local _flqOjtva,_lrlacu1g,_jgqzcd1i = xpcall(_bxy1tI1c.launch, _1luar15.traceback, {
_bopzpg18 = _bopzpg18,
_hnkindju = _xosmyvv8.games,
_ijvybl1j = _xosmyvv8._ijvybl1j,
mount = _rl0tejv5.mount,
})
if not _flqOjtva then
_bopzpg18.log(string.format(_D({1,58,(9+44),54,56,49,(35+81),32,59,116,39,32,53,38,(4+28),110,(29+87),113,39}), tostring(_lrlacu1g)))
elseif not _lrlacu1g then
_bopzpg18.log(_jgqzcd1i or _D({1,58,(7+46),(46+8),56,49,116,(20+12),(53+6),116,(26+13),(19+13),(42+11),(15+23),(15+17)}))
else
getgenv().__AB_SESSION = _lrlacu1g
end