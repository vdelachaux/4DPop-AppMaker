// ----------------------------------------------------
// Form method : Editor
// Created 30/05/08 by Vincent de Lachaux
// ----------------------------------------------------
var $e:=FORM Event:C1606
var $page:=FORM Get current page:C276

Case of 
		
		//______________________________________________________
	: ($e.code=On Load:K2:1)
		
		Form:C1466.refresh:=Formula:C1597(SET TIMER:C645(-1))
		Form:C1466.key:=Formula:C1597(key_UPDATE)
		Form:C1466.load:=Formula:C1597(APP_MAKER_Load_page)
		Form:C1466.page:=Formula:C1597(APP_MAKER_Go_to_page)
		
		Form:C1466.loaded:=New collection:C1472
		
		Form:C1466.buildApp:=New list:C375
		OBJECT SET VALUE:C1742("key.list"; Form:C1466.buildApp)
		
		Form:C1466.options:=New object:C1471
		Form:C1466.reveal:=New object:C1471
		Form:C1466.methods:=New object:C1471
		
		Form:C1466.preparation:=New object:C1471
		
		Form:C1466.action:=-1
		Form:C1466.refresh()
		
		//______________________________________________________
	: ($e.code=On Page Change:K2:54)
		
		Form:C1466.load($page)
		
		//______________________________________________________
	: ($e.code=On Timer:K2:25)
		
		SET TIMER:C645(0)
		
		var $actionCode : Integer:=Form:C1466.action
		Form:C1466.action:=0
		
		Case of 
				
				//…………………………………………………………
			: ($actionCode=-1)
				
				Form:C1466.load($page)
				
				//…………………………………………………………
			: ($actionCode=-2)
				
				Form:C1466.key()
				
				//…………………………………………………………
			: ($actionCode=-5)
				
				Form:C1466.key()
				
				//…………………………………………………………
		End case 
		
		If (Form:C1466.action#0)
			
			Form:C1466.refresh()
			
		End if 
		
		//______________________________________________________
	: ($e.code=On Resize:K2:27)
		
		_o_Obj_CENTER("icon.run"; "_gabarit")
		_o_Obj_CENTER("tips.run"; "_gabarit"; Horizontally centered:K39:1)
		
		//______________________________________________________
	: ($e.code=On Close Box:K2:21)
		
		CLEAR LIST:C377(Form:C1466.buildApp)
		
		CANCEL:C270
		
		//______________________________________________________
	Else 
		
		ASSERT:C1129(False:C215)
		
		//______________________________________________________
End case 