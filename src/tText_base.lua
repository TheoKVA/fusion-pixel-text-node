{
	Tools = ordered() {
		tText = TextPlus {
			CtrlWZoom = false,
			Inputs = {
				Width = Input { Value = 1920, },
				Height = Input { Value = 1080, },
				UseFrameFormatSettings = Input { Value = 0, },
				["Gamut.SLogVersion"] = Input { Value = FuID { "SLog2" }, },
				Wrap = Input { Value = 1, },
				-- Close the group of inputs that are not used in the UI
				LayoutRotation = Input { Value = 0, },
				Background = Input { Value = 0, },
				TransformRotation = Input { Value = 0, },
				Softness1 = Input { Value = 0, },
				Position1 = Input { Value = 0, },
				ImageNest = Input { Value = 0, },
				-- Default values
				StyledText = Input { Value = "Lorem ipsum\ndolor sit amet", },
				Font = Input { Value = "RTS Neue", },
				Style = Input { Value = "Regular", },
				-- Default Alignements Values
				VerticalJustificationNew = Input { Value = 3, },
				HorizontalJustificationNew = Input { Value = 3, },
				VerticalTopCenterBottom = Input { Value = 1, },
				HorizontalLeftCenterRight = Input { Value = -1, },
				-- New Sizes
				Size = Input { Expression = "SizePx/(Width*0.7801904761904762)" },
				LineSpacing = Input { Expression = "LineSpacingPx/(Width*0.8)/Size", },
				CharacterSpacing = Input { Expression = "((Size*(Width*0.7801904761904762)*CharacterSpacingPrct/100)/(Size*Width))+1", },
				-- ADJUSTMENT
				TextboxAscender = Input { Expression = "Size*0.6594285714285715" },
				TextboxDescender = Input { Expression = "Size*-0.14057142857142857" },
				CharacterAdjustL = Input { Expression = "Size*-0.0700952380952381" },
				CharacterAdjustVertical = Input { Expression = "Size*0.6396190476190476" },
				-- ALIGNEMENT
				VerticalTopCenterBottom = Input { Expression = "iif(AnchorPointAjustmentVerticalInput == 2, -1, iif(AnchorPointAjustmentVerticalInput == 1, 0, 1))",},
				HorizontalLeftCenterRight = Input { Expression = "iif(AnchorPointAjustmentLateralInput == 0, -1, iif(AnchorPointAjustmentLateralInput == 1, 0, 1))",},
				-- Max width if box
				Further1 = Input { Expression = "iif(LayoutType == 1, 1, 0)", },
				LayoutWidth = Input { Expression = "TextBoxWidthPx/Width" },
				LayoutHeight = Input { Expression = "TextBoxHeightPx/Height" },
				CharacterOffset = Input { Expression = [=[:
						local base = Point(0,0)

						-- if TEXT BOX
						if LayoutType == 1 then
							local TextBoxX = 0
							local TextBoxY = 0
							-- LEFT
							if HorizontalLeftCenterRight == -1 then
								TextBoxX = LayoutWidth/2
							end
							-- CENTER
							if HorizontalLeftCenterRight == 0 then
								TextBoxX = 0
							end
							-- RIGHT
							if HorizontalLeftCenterRight == 1 then
								TextBoxX = -LayoutWidth/2
							end
							-- TOP
							if VerticalTopCenterBottom == -1 then
								TextBoxY = - TextBoxHeightPx / Width / 2
							end
							-- CENTER
							if VerticalTopCenterBottom == 0 then
								TextBoxY = 0
							end
							-- BOTTOM
							if VerticalTopCenterBottom == 1 then
								TextBoxY = TextBoxHeightPx / Width / 2
							end
							base = Point(TextBoxX, TextBoxY)
						end

						-- if LEFT && anchor point "L"
						local adjustL = Point(0,0)
						if HorizontalLeftCenterRight == -1 and AnchorPointAjustmentHorizontalInput == 1 then
							adjustL = Point(CharacterAdjustL, 0)
						end

						-- if TOP
						local adjustVerti = Point(0,0)
						if VerticalTopCenterBottom == -1 then
							if LayoutType == 1 then
								adjustVerti = Point(0, TextboxAscender)
							else
								adjustVerti = Point(0, CharacterAdjustVertical)
							end
						end

						-- if BOTTOM and TEXTBOX
						if VerticalTopCenterBottom == 1 and LayoutType == 1 then
							adjustVerti = Point(0, TextboxDescender)
						end

						-- if CENTER (vertical)
						if VerticalTopCenterBottom == 0 then
							if LayoutType == 1 then
								adjustVerti = Point(0, TextboxAscender/4)
							else
								adjustVerti = Point(0, CharacterAdjustVertical/4)
							end
						end
						
						return base + adjustL + adjustVerti
					]=]
				},
			},
			ViewInfo = OperatorInfo { },
			UserControls = ordered() {
				TextDataNest = {
					LINKS_Name = "Old Control",
					LINKID_DataType = "Number",
					INPID_InputControl = "LabelControl",
					LBLC_DropDownButton = true,
					LBLC_NumInputs = 20,
					LBLC_NestLevel = 1,
					LBLCID_HideUpToID = "Direction",
					ICS_ControlPage = "Text",
					INP_External = false,
					INP_Passive = true
				},
				Size = { ICS_ControlPage = "Text" },
				CharacterSpacingClone = { ICS_ControlPage = "Text" },
				LineSpacingClone = { ICS_ControlPage = "Text" },
				VerticalTopCenterBottom = { ICS_ControlPage = "Text" },
				VerticallyJustified = { ICS_ControlPage = "Text" },
				HorizontalLeftCenterRight = { ICS_ControlPage = "Text" },
				HorizontallyJustified = { ICS_ControlPage = "Text" },
				LineDirection = { ICS_ControlPage = "Text" },
				Direction = { ICS_ControlPage = "Text" },
				Strikeout = { ICS_ControlPage = "Text" },
				Underline = { ICS_ControlPage = "Text" },
				VerticalJustificationTop = { ICS_ControlPage = "Text" },
				VerticalJustificationCenter = { ICS_ControlPage = "Text" },
				VerticalJustificationBottom = { ICS_ControlPage = "Text" },
				HorizontalJustificationLeft = { ICS_ControlPage = "Text" },
				HorizontalJustificationCenter = { ICS_ControlPage = "Text" },
				HorizontalJustificationRight = { ICS_ControlPage = "Text" },
				Scroll = { ICS_ControlPage = "Text" },
				Start = { ICS_ControlPage = "Text" },
				End = { ICS_ControlPage = "Text" },
                -- =================
				-- == TEXT INPUTS ==
                -- =================
				Info_0 = {
					LINKS_Name = "TYPOGRAPHY",
					LINKID_DataType = "Number",
					LBLC_DropDownButton = false,
					INPID_InputControl = "LabelControl",
					INP_Passive = true,
					INP_External = false,
					ICS_ControlPage = "Text",
				},
				SizePx = {
					LINKS_Name = "Size (px)",
					LINKID_DataType = "Number",
					INPID_InputControl = "SliderControl",
					INP_Default = 50,
					INP_Integer = true,
					INP_MinScale = 0,
					INP_MaxScale = 200,
					INP_MinAllowed = 0,
					INP_MaxAllowed = 1000000,
					INP_SplineType = "Default",
					ICS_ControlPage = "Text"
				},
				LineSpacingPx = {
					LINKS_Name = "Line Height (px)",
					LINKID_DataType = "Number",
					INPID_InputControl = "SliderControl",
					INP_Default = 50,
					INP_Integer = true,
					INP_MinScale = 0,
					INP_MaxScale = 200,
					INP_MinAllowed = 0,
					INP_MaxAllowed = 1000000,
					INP_SplineType = "Default",
					ICS_ControlPage = "Text"
				},
				CharacterSpacingPrct = {
					LINKS_Name = "Letter Spacing (%)",
					LINKID_DataType = "Number",
					INPID_InputControl = "SliderControl",
					INP_Default = 0,
					INP_Integer = false,
					INP_MinScale = -5,
					INP_MaxScale = 5,
					INP_MinAllowed = -1000000,
					INP_MaxAllowed = 1000000,
					INP_SplineType = "Default",
					ICS_ControlPage = "Text"
				},
				AnchorPointAjustmentHorizontalInput = {
					LINKS_Name = "Anchor Point",
					LINKID_DataType = "Number",
					INPID_InputControl = "MultiButtonControl",
					INP_Default = 1,
					INP_Integer = true,
					INP_MinScale = 0,
					INP_MaxScale = 100,
					INP_MinAllowed = -1000000,
					INP_MaxAllowed = 1000000,
					INP_SplineType = "Default",
					{ MBTNC_AddButton = "None" },
					{ MBTNC_AddButton = "L" },
					MBTNC_ShowBasicButton = true,
					MBTNC_ShowToolTip = false,
					MBTNC_ShowName = false,
					MBTNC_StretchToFit = false,
					INP_External = false,
					ICS_ControlPage = "Text"
				},
				AnchorPointAjustmentVerticalInput = {
					LINKS_Name = "Vertical Alignment",
					LINKID_DataType = "Number",
					INPID_InputControl = "MultiButtonControl",
					INP_Default = 0,
					INP_Integer = true,
					INP_MinScale = 0,
					INP_MaxScale = 100,
					INP_MinAllowed = -1000000,
					INP_MaxAllowed = 1000000,
					INP_SplineType = "Default",
					{ MBTNC_AddButton = "BOTTOM" },
					{ MBTNC_AddButton = "CENTER" },
					{ MBTNC_AddButton = "TOP" },
					MBTNC_ShowBasicButton = true,
					MBTNC_ShowToolTip = false,
					MBTNC_ShowName = false,
					MBTNC_StretchToFit = false,
					INP_External = false,
					ICS_ControlPage = "Text"
				},
				AnchorPointAjustmentLateralInput = {
					LINKS_Name = "Horizontal Alignment",
					LINKID_DataType = "Number",
					INPID_InputControl = "MultiButtonControl",
					INP_Default = 0,
					INP_Integer = true,
					INP_MinScale = 0,
					INP_MaxScale = 100,
					INP_MinAllowed = -1000000,
					INP_MaxAllowed = 1000000,
					INP_SplineType = "Default",
					{ MBTNC_AddButton = "LEFT" },
					{ MBTNC_AddButton = "CENTER" },
					{ MBTNC_AddButton = "RIGHT" },
					MBTNC_ShowBasicButton = true,
					MBTNC_ShowToolTip = false,
					MBTNC_ShowName = false,
					MBTNC_StretchToFit = false,
					INP_External = false,
					ICS_ControlPage = "Text"
				},
				Empty_1 = { LINKS_Name = "", LINKID_DataType = "Number", LBLC_DropDownButton = false, INPID_InputControl = "LabelControl", INP_Passive = true, INP_External = false, ICS_ControlPage = "Text",},
				title = {
					LINKS_Name = "OUTPUT SIZE",
					LINKID_DataType = "Number",
					LBLC_DropDownButton = false,
					INPID_InputControl = "LabelControl",
					INP_External = false,
					INP_Passive = true,
					ICS_ControlPage = "Text",
				},
				UseFrameFormatSettings  = {
					LINKS_Name = "Auto Resolution",
					ICS_ControlPage = "Text",
				},
				Width  = {
					ICS_ControlPage = "Text",
				},
				Height  = {
					ICS_ControlPage = "Text",
				},
                -- ================
				-- == LAYOUT TAB ==
                -- ================
				TextDataNestLayout = {
					LINKS_Name = "Old Control",
					LINKID_DataType = "Number",
					INPID_InputControl = "LabelControl",
					LBLC_DropDownButton = true,
					LBLC_NumInputs = 2,
					LBLC_NestLevel = 1,
					LBLCID_HideUpToID = "Direction",
					ICS_ControlPage = "Layout",
					INP_External = false,
					INP_Passive = true
				},
				LayoutWidth = { ICS_ControlPage = "Layout", },
				LayoutHeight = { ICS_ControlPage = "Layout", },
				Further1 = {
					LINKS_Name = "Further1",
					LINKID_DataType = "Number",
					INPID_InputControl = "LabelControl",
					LBLC_DropDownButton = true,
					LBLC_NumInputs = 3, -- NUMBER OF ELEMENT IN GROUP
					LBLC_NestLevel = 1,
					INP_Passive = false,
					IC_Visible = false,
					ICS_ControlPage = "Layout",
				},
				title_textBox = {
					LINKS_Name = "TEXTBOX SIZE",
					LINKID_DataType = "Number",
					LBLC_DropDownButton = false,
					INPID_InputControl = "LabelControl",
					INP_External = false,
					INP_Passive = true,
					ICS_ControlPage = "Layout",
				},
				TextBoxWidthPx = {
					LINKS_Name = "Text Box Width (px)",
					LINKID_DataType = "Number",
					INPID_InputControl = "SliderControl",
					INP_Default = 500,
					INP_Integer = true,
					INP_MinScale = 0,
					INP_MaxScale = 1920,
					INP_MinAllowed = 0,
					INP_MaxAllowed = 1000000,
					INP_SplineType = "Default",
					ICS_ControlPage = "Layout"
				},
				TextBoxHeightPx = {
					LINKS_Name = "Text Box Height (px)",
					LINKID_DataType = "Number",
					INPID_InputControl = "SliderControl",
					INP_Default = 500,
					INP_Integer = true,
					INP_MinScale = 0,
					INP_MaxScale = 1080,
					INP_MinAllowed = 0,
					INP_MaxAllowed = 1000000,
					INP_SplineType = "Default",
					ICS_ControlPage = "Layout"
				},

                -- ===================
				-- == TRANSFORM TAB ==
                -- ===================
				
				TextboxAscender = {
					LINKS_Name = "Textbox Ascender",
					LINKID_DataType = "Number",
					INPID_InputControl = "SliderControl",
					INP_Default = 0,
					ICS_ControlPage = "Transform"
				},
				TextboxDescender = {
					LINKS_Name = "Textbox Descender",
					LINKID_DataType = "Number",
					INPID_InputControl = "SliderControl",
					INP_Default = 0,
					ICS_ControlPage = "Transform"
				},
				CharacterAdjustL = {
					LINKS_Name = "Character Adjustment L",
					LINKID_DataType = "Number",
					INPID_InputControl = "SliderControl",
					INP_Default = 0,
					ICS_ControlPage = "Transform"
				},
				CharacterAdjustVertical = {
					LINKS_Name = "Character Adjustment Vertical",
					LINKID_DataType = "Number",
					INPID_InputControl = "SliderControl",
					INP_Default = 0,
					ICS_ControlPage = "Transform"
				},
				
                -- =================
				-- ==  IMAGE TAB  ==
                -- =================
				InfoTitle = {
					LINKS_Name = "/!\\ IMAGE SIZE is set in TEXT TAB /!\\",
					LINKID_DataType = "Number",
					LBLC_DropDownButton = false,
					INPID_InputControl = "LabelControl",
					INP_External = false,
					INP_Passive = true,
					ICS_ControlPage = "Image",
				},

				-- =====================
				-- =====================
				CopyrightEmpty = {
					LINKS_Name = "",
					LINKID_DataType = "Number",
					LBLC_DropDownButton = false,
					INPID_InputControl = "LabelControl",
					INP_External = false,
					INP_Passive = true,
					ICS_ControlPage = "Common",
				},
				Author = {
					LINKS_Name = "Author: Theo Francart",
					LINKID_DataType = "Number",
					LBLC_DropDownButton = false,
					INPID_InputControl = "LabelControl",
					INP_Passive = true,
					INP_External = false,
					ICS_ControlPage = "Common",
				},
				Copyright = {
					LINKS_Name = "@RTS - Radio Television Suisse",
					LINKID_DataType = "Number",
					LBLC_DropDownButton = false,
					INPID_InputControl = "LabelControl",
					INP_Passive = true,
					INP_External = false,
					ICS_ControlPage = "Common",
				},
			}
		}
	}
}