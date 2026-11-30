If (FORM Event.code=On Data Change)
	If (Form.dropProject.index>=0)
		If (Form.dropProject.values[Form.dropProject.index]="（新規プロジェクト）")
			OBJECT SET VISIBLE(*; "inpNewProject"; True)
			OBJECT SET VISIBLE(*; "inpAssignee"; True)
		Else
			OBJECT SET VISIBLE(*; "inpNewProject"; False)
			OBJECT SET VISIBLE(*; "inpAssignee"; False)
		End if
	End if
End if
