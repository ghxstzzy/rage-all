--nebula.tech — full
if _G.Nebula_LOADED then return end
_G.Nebula_LOADED = true
pcall(function() if setfpscap then setfpscap(240) end end)
repeat task.wait() until game:IsLoaded()

local Players           = game:GetService("Players")
local RunService        = game:GetService("RunService")
local Workspace         = game:GetService("Workspace")
local UIS               = game:GetService("UserInputService")
local GuiService        = game:GetService("GuiService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService      = game:GetService("TweenService")
local Lighting          = game:GetService("Lighting")
local LP                = Players.LocalPlayer
local Camera            = Workspace.CurrentCamera
local player, camera, workspace = LP, Camera, Workspace
local UserInputService = UIS

local CoreGui
pcall(function() if gethui then CoreGui = gethui() end end)
CoreGui = CoreGui or game:GetService("CoreGui")

hookmetamethod    = hookmetamethod    or function() return function() end end
newcclosure       = newcclosure       or function(f) return f end
checkcaller       = checkcaller       or function() return false end
getnamecallmethod = getnamecallmethod or function() return "" end

--library
local library = (function()
    --[[

    Milenium Library
    -> Made by @finobe 
    -> Kind of got bored idk what to do with life
    -> Idk who or why this got leaked, ui was VERY popular and high in demand with customers
]]

-- Variables 
    local uis = game:GetService("UserInputService") 
    local players = game:GetService("Players") 
    local ws = game:GetService("Workspace")
    local rs = game:GetService("ReplicatedStorage")
    local http_service = game:GetService("HttpService")
    local gui_service = game:GetService("GuiService")
    local lighting = game:GetService("Lighting")
    local run = game:GetService("RunService")
    local stats = game:GetService("Stats")
    local coregui = game:GetService("CoreGui")
    local debris = game:GetService("Debris")
    local tween_service = game:GetService("TweenService")
    local sound_service = game:GetService("SoundService")

    local vec2 = Vector2.new
    local vec3 = Vector3.new
    local dim2 = UDim2.new
    local dim = UDim.new 
    local rect = Rect.new
    local cfr = CFrame.new
    local empty_cfr = cfr()
    local point_object_space = empty_cfr.PointToObjectSpace
    local angle = CFrame.Angles
    local dim_offset = UDim2.fromOffset

    local color = Color3.new
    local rgb = Color3.fromRGB
    local hex = Color3.fromHex
    local hsv = Color3.fromHSV
    local rgbseq = ColorSequence.new
    local rgbkey = ColorSequenceKeypoint.new
    local numseq = NumberSequence.new
    local numkey = NumberSequenceKeypoint.new

    local camera = ws.CurrentCamera
    local lp = players.LocalPlayer 
    local mouse = lp:GetMouse() 
    local gui_offset = gui_service:GetGuiInset().Y

    local max = math.max 
    local floor = math.floor 
    local min = math.min 
    local abs = math.abs 
    local noise = math.noise
    local rad = math.rad 
    local random = math.random 
    local pow = math.pow 
    local sin = math.sin 
    local pi = math.pi 
    local tan = math.tan 
    local atan2 = math.atan2 
    local clamp = math.clamp 

    local insert = table.insert 
    local find = table.find 
    local remove = table.remove
    local concat = table.concat
-- 

-- Library init
    getgenv().library = {
        directory = "milenium",
        folders = {
            "/fonts",
            "/configs",
        },
        flags = {},
        config_flags = {},
        connections = {},   
        notifications = {notifs = {}},
        current_open; 
    }

    local themes = {
        preset = {
            accent = rgb(155, 150, 219),
        }, 

        utility = {
            accent = {
                BackgroundColor3 = {}, 	
                TextColor3 = {}, 
                ImageColor3 = {}, 
                ScrollBarImageColor3 = {} 
            },
        }
    }

    local keys = {
        [Enum.KeyCode.LeftShift] = "LS",
        [Enum.KeyCode.RightShift] = "RS",
        [Enum.KeyCode.LeftControl] = "LC",
        [Enum.KeyCode.RightControl] = "RC",
        [Enum.KeyCode.Insert] = "INS",
        [Enum.KeyCode.Backspace] = "BS",
        [Enum.KeyCode.Return] = "Ent",
        [Enum.KeyCode.LeftAlt] = "LA",
        [Enum.KeyCode.RightAlt] = "RA",
        [Enum.KeyCode.CapsLock] = "CAPS",
        [Enum.KeyCode.One] = "1",
        [Enum.KeyCode.Two] = "2",
        [Enum.KeyCode.Three] = "3",
        [Enum.KeyCode.Four] = "4",
        [Enum.KeyCode.Five] = "5",
        [Enum.KeyCode.Six] = "6",
        [Enum.KeyCode.Seven] = "7",
        [Enum.KeyCode.Eight] = "8",
        [Enum.KeyCode.Nine] = "9",
        [Enum.KeyCode.Zero] = "0",
        [Enum.KeyCode.KeypadOne] = "Num1",
        [Enum.KeyCode.KeypadTwo] = "Num2",
        [Enum.KeyCode.KeypadThree] = "Num3",
        [Enum.KeyCode.KeypadFour] = "Num4",
        [Enum.KeyCode.KeypadFive] = "Num5",
        [Enum.KeyCode.KeypadSix] = "Num6",
        [Enum.KeyCode.KeypadSeven] = "Num7",
        [Enum.KeyCode.KeypadEight] = "Num8",
        [Enum.KeyCode.KeypadNine] = "Num9",
        [Enum.KeyCode.KeypadZero] = "Num0",
        [Enum.KeyCode.Minus] = "-",
        [Enum.KeyCode.Equals] = "=",
        [Enum.KeyCode.Tilde] = "~",
        [Enum.KeyCode.LeftBracket] = "[",
        [Enum.KeyCode.RightBracket] = "]",
        [Enum.KeyCode.RightParenthesis] = ")",
        [Enum.KeyCode.LeftParenthesis] = "(",
        [Enum.KeyCode.Semicolon] = ",",
        [Enum.KeyCode.Quote] = "'",
        [Enum.KeyCode.BackSlash] = "\\",
        [Enum.KeyCode.Comma] = ",",
        [Enum.KeyCode.Period] = ".",
        [Enum.KeyCode.Slash] = "/",
        [Enum.KeyCode.Asterisk] = "*",
        [Enum.KeyCode.Plus] = "+",
        [Enum.KeyCode.Period] = ".",
        [Enum.KeyCode.Backquote] = "`",
        [Enum.UserInputType.MouseButton1] = "MB1",
        [Enum.UserInputType.MouseButton2] = "MB2",
        [Enum.UserInputType.MouseButton3] = "MB3",
        [Enum.KeyCode.Escape] = "ESC",
        [Enum.KeyCode.Space] = "SPC",
    }
        
    library.__index = library

    for _, path in next, library.folders do 
        makefolder(library.directory .. path)
    end

    local flags = library.flags 
    local config_flags = library.config_flags
    local notifications = library.notifications 

    local fonts = {}; do
        function Register_Font(Name, Weight, Style, Asset)
            if not isfile(Asset.Id) then
                writefile(Asset.Id, Asset.Font)
            end

            if isfile(Name .. ".font") then
                delfile(Name .. ".font")
            end

            local Data = {
                name = Name,
                faces = {
                    {
                        name = "Normal",
                        weight = Weight,
                        style = Style,
                        assetId = getcustomasset(Asset.Id),
                    },
                },
            }

            writefile(Name .. ".font", http_service:JSONEncode(Data))

            return getcustomasset(Name .. ".font");
        end
        
        local Medium = Register_Font("Medium", 200, "Normal", {
            Id = "Medium.ttf",
            Font = game:HttpGet("https://github.com/i77lhm/storage/raw/refs/heads/main/fonts/Inter_28pt-Medium.ttf"),
        })

        local SemiBold = Register_Font("SemiBold", 200, "Normal", {
            Id = "SemiBold.ttf",
            Font = game:HttpGet("https://github.com/i77lhm/storage/raw/refs/heads/main/fonts/Inter_28pt-SemiBold.ttf"),
        })

        fonts = {
            small = Font.new(Medium, Enum.FontWeight.Regular, Enum.FontStyle.Normal);
            font = Font.new(SemiBold, Enum.FontWeight.Regular, Enum.FontStyle.Normal);
        }
    end
--

-- Library functions 
    -- Misc functions
        function library:tween(obj, properties, easing_style, time) 
            local tween = tween_service:Create(obj, TweenInfo.new(time or 0.25, easing_style or Enum.EasingStyle.Quint, Enum.EasingDirection.InOut, 0, false, 0), properties):Play()
                
            return tween
        end

        function library:resizify(frame) 
            local Frame = Instance.new("TextButton")
            Frame.Position = dim2(1, -10, 1, -10)
            Frame.BorderColor3 = rgb(0, 0, 0)
            Frame.Size = dim2(0, 10, 0, 10)
            Frame.BorderSizePixel = 0
            Frame.BackgroundColor3 = rgb(255, 255, 255)
            Frame.Parent = frame
            Frame.BackgroundTransparency = 1 
            Frame.Text = ""

            local resizing = false 
            local start_size 
            local start 
            local og_size = frame.Size  

            Frame.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    resizing = true
                    start = input.Position
                    start_size = frame.Size
                end
            end)

            Frame.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    resizing = false
                end
            end)

            library:connection(uis.InputChanged, function(input, game_event) 
                if resizing and input.UserInputType == Enum.UserInputType.MouseMovement then
                    local viewport_x = camera.ViewportSize.X
                    local viewport_y = camera.ViewportSize.Y

                    local current_size = dim2(
                        start_size.X.Scale,
                        math.clamp(
                            start_size.X.Offset + (input.Position.X - start.X),
                            og_size.X.Offset,
                            viewport_x
                        ),
                        start_size.Y.Scale,
                        math.clamp(
                            start_size.Y.Offset + (input.Position.Y - start.Y),
                            og_size.Y.Offset,
                            viewport_y
                        )
                    )

                    library:tween(frame, {Size = current_size}, Enum.EasingStyle.Linear, 0.05)
                end
            end)
        end 

        function fag(tbl)
            local Size = 0
            
            for _ in tbl do
                Size = Size + 1
            end
        
            return Size
        end
        
        function library:next_flag()
            local index = fag(library.flags) + 1;
            local str = string.format("flagnumber%s", index)
            
            return str;
        end 

        function library:mouse_in_frame(uiobject)
            local y_cond = uiobject.AbsolutePosition.Y <= mouse.Y and mouse.Y <= uiobject.AbsolutePosition.Y + uiobject.AbsoluteSize.Y
            local x_cond = uiobject.AbsolutePosition.X <= mouse.X and mouse.X <= uiobject.AbsolutePosition.X + uiobject.AbsoluteSize.X

            return (y_cond and x_cond)
        end

                function library:draggify(frame)
            local dragging = false
            local start
            local start_pos

            frame.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    dragging = true
                    start = input.Position
                    start_pos = frame.Position
                end
            end)

            frame.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    dragging = false
                end
            end)

            library:connection(uis.InputChanged, function(input, game_event)
                if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                    local current_position = dim2(
                        0,
                        start_pos.X.Offset + (input.Position.X - start.X),
                        0,
                        start_pos.Y.Offset + (input.Position.Y - start.Y)
                    )

                    library:tween(frame, {Position = current_position}, Enum.EasingStyle.Linear, 0.05)
                    library:close_element()
                end
            end)
        end
 

        function library:convert(str)
            local values = {}

            for value in string.gmatch(str, "[^,]+") do
                insert(values, tonumber(value))
            end
            
            if #values == 4 then              
                return unpack(values)
            else 
                return
            end
        end
        
        function library:convert_enum(enum)
            local enum_parts = {}
        
            for part in string.gmatch(enum, "[%w_]+") do
                insert(enum_parts, part)
            end
        
            local enum_table = Enum
            for i = 2, #enum_parts do
                local enum_item = enum_table[enum_parts[i]]
        
                enum_table = enum_item
            end
        
            return enum_table
        end

        local config_holder;
        function library:update_config_list() 
            if not config_holder then 
                return 
            end
            
            local list = {}
            
            for idx, file in listfiles(library.directory .. "/configs") do
                local name = file:gsub(library.directory .. "/configs\\", ""):gsub(".cfg", ""):gsub(library.directory .. "\\configs\\", "")
                list[#list + 1] = name
            end

            config_holder.refresh_options(list)
        end 

        function library:get_config()
            local Config = {}
            
            for _, v in next, flags do
                if type(v) == "table" and v.key then
                    Config[_] = {active = v.active, mode = v.mode, key = tostring(v.key)}
                elseif type(v) == "table" and v["Transparency"] and v["Color"] then
                    Config[_] = {Transparency = v["Transparency"], Color = v["Color"]:ToHex()}
                else
                    Config[_] = v
                end
            end 
            
            return http_service:JSONEncode(Config)
        end

        function library:load_config(config_json) 
            local config = http_service:JSONDecode(config_json)
            
            for _, v in config do 
                local function_set = library.config_flags[_]
                
                if _ == "config_name_list" then 
                    continue 
                end

                if function_set then 
                    if type(v) == "table" and v["Transparency"] and v["Color"] then
                        function_set(hex(v["Color"]), v["Transparency"])
                    elseif type(v) == "table" and v["active"] then 
                        function_set(v)
                    else
                        function_set(v)
                    end
                end 
            end 
        end 
        
        function library:round(number, float) 
            local multiplier = 1 / (float or 1)

            return floor(number * multiplier + 0.5) / multiplier
        end 

        function library:apply_theme(instance, theme, property) 
            insert(themes.utility[theme][property], instance)
        end

        function library:update_theme(theme, color)
            for _, property in themes.utility[theme] do 

                for m, object in property do 
                    if object[_] == themes.preset[theme] then 
                        object[_] = color 
                    end 
                end 
            end 

            themes.preset[theme] = color 
        end 

        function library:connection(signal, callback)
            local connection = signal:Connect(callback)
            
            insert(library.connections, connection)

            return connection 
        end

        function library:close_element(new_path) 
            local open_element = library.current_open

            if open_element and new_path ~= open_element then
                open_element.set_visible(false)
                open_element.open = false;
            end 

            if new_path ~= open_element then 
                library.current_open = new_path or nil;
            end
        end 

        function library:create(instance, options)
            local ins = Instance.new(instance) 
            
            for prop, value in options do 
                ins[prop] = value
            end
            
            return ins 
        end

        function library:unload_menu() 
            if library[ "items" ] then 
                library[ "items" ]:Destroy()
            end

            if library[ "other" ] then 
                library[ "other" ]:Destroy()
            end 
            
            for index, connection in library.connections do 
                connection:Disconnect() 
                connection = nil 
            end
            
            library = nil 
        end 
    --
    
    -- Library element functions
        function library:window(properties)
            local cfg = { 
                suffix = properties.suffix or properties.Suffix or "tech";
                name = properties.name or properties.Name or "nebula";
                game_name = properties.gameInfo or properties.game_info or properties.GameInfo or "Milenium for Counter-Strike: Global Offensive";
                size = properties.size or properties.Size or dim2(0, 700, 0, 565);
                selected_tab;
                items = {};

                tween;
            }
            
            library[ "items" ] = library:create( "ScreenGui" , {
                Parent = coregui;
                Name = "\0";
                Enabled = true;
                ZIndexBehavior = Enum.ZIndexBehavior.Global;
                IgnoreGuiInset = true;
            });
            
            library[ "other" ] = library:create( "ScreenGui" , {
                Parent = coregui;
                Name = "\0";
                Enabled = false;
                ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
                IgnoreGuiInset = true;
            }); 

            local items = cfg.items; do
                items[ "main" ] = library:create( "Frame" , {
                    Parent = library[ "items" ];
                    Size = cfg.size;
                    Name = "\0";
                    Position = dim2(0.5, -cfg.size.X.Offset / 2, 0.5, -cfg.size.Y.Offset / 2);
                    BorderColor3 = rgb(0, 0, 0);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(14, 14, 16)
                }); items[ "main" ].Position = dim2(0, items[ "main" ].AbsolutePosition.X, 0, items[ "main" ].AbsolutePosition.Y)
                
                library:create( "UICorner" , {
                    Parent = items[ "main" ];
                    CornerRadius = dim(0, 10)
                });
                
                library:create( "UIStroke" , {
                    Color = rgb(23, 23, 29);
                    Parent = items[ "main" ];
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                });
                
                items[ "side_frame" ] = library:create( "Frame" , {
                    Parent = items[ "main" ];
                    BackgroundTransparency = 1;
                    Name = "\0";
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 196, 1, -25);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(14, 14, 16)
                });
                
                library:create( "Frame" , {
                    AnchorPoint = vec2(1, 0);
                    Parent = items[ "side_frame" ];
                    Position = dim2(1, 0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 1, 1, 0);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(21, 21, 23)
                });
                
                items[ "button_holder" ] = library:create( "ScrollingFrame" , {
                    Parent = items[ "side_frame" ];
                    Name = "\0";ScrollBarThickness = 2;
CanvasSize = dim2(0, 0, 0, 0);
AutomaticCanvasSize = Enum.AutomaticSize.Y;
ScrollingDirection = Enum.ScrollingDirection.Y;
                    BackgroundTransparency = 1;
                    Position = dim2(0, 0, 0, 60);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 1, -60);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                }); cfg.button_holder = items[ "button_holder" ];
                
                library:create( "UIListLayout" , {
                    Parent = items[ "button_holder" ];
                    Padding = dim(0, 5);
                    SortOrder = Enum.SortOrder.LayoutOrder
                });
                
                library:create( "UIPadding" , {
                    PaddingTop = dim(0, 16);
                    PaddingBottom = dim(0, 36);
                    Parent = items[ "button_holder" ];
                    PaddingRight = dim(0, 11);
                    PaddingLeft = dim(0, 10)
                });

                local accent = themes.preset.accent
                items[ "title" ] = library:create( "TextLabel" , {
                    FontFace = fonts.font;
                    BorderColor3 = rgb(0, 0, 0);
                    Text = name;
                    Parent = items[ "side_frame" ];
                    Name = "\0";
                    Text = string.format('<u>%s</u><font color = "rgb(255, 255, 255)">%s</font>', cfg.name, cfg.suffix);
                    BackgroundTransparency = 1;
                    Size = dim2(1, 0, 0, 70);
                    TextColor3 = themes.preset.accent;
                    BorderSizePixel = 0;
                    RichText = true;
                    TextSize = 30;
                    BackgroundColor3 = rgb(255, 255, 255)
                }); library:apply_theme(items[ "title" ], "accent", "TextColor3");
                
                items[ "multi_holder" ] = library:create( "Frame" , {
                    Parent = items[ "main" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Position = dim2(0, 196, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -196, 0, 56);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                }); cfg.multi_holder = items[ "multi_holder" ];
                
                library:create( "Frame" , {
                    AnchorPoint = vec2(0, 1);
                    Parent = items[ "multi_holder" ];
                    Position = dim2(0, 0, 1, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 0, 1);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(21, 21, 23)
                });
                
                items[ "shadow" ] = library:create( "ImageLabel" , {
                    ImageColor3 = rgb(0, 0, 0);
                    ScaleType = Enum.ScaleType.Slice;
                    Parent = items[ "main" ];
                    BorderColor3 = rgb(0, 0, 0);
                    Name = "\0";
                    BackgroundColor3 = rgb(255, 255, 255);
                    Size = dim2(1, 75, 1, 75);
                    AnchorPoint = vec2(0.5, 0.5);
                    Image = "rbxassetid://112971167999062";
                    BackgroundTransparency = 1;
                    Position = dim2(0.5, 0, 0.5, 0);
                    SliceScale = 0.75;
                    ZIndex = -100;
                    BorderSizePixel = 0;
                    SliceCenter = rect(vec2(112, 112), vec2(147, 147))
                });
                
                items[ "global_fade" ] = library:create( "Frame" , {
                    Parent = items[ "main" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Position = dim2(0, 196, 0, 56);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -196, 1, -81);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(14, 14, 16);
                    ZIndex = 2;
                });                

                library:create( "UICorner" , {
                    Parent = items[ "shadow" ];
                    CornerRadius = dim(0, 5)
                });
                
                items[ "info" ] = library:create( "Frame" , {
                    AnchorPoint = vec2(0, 1);
                    Parent = items[ "main" ];
                    Name = "\0";
                    Position = dim2(0, 0, 1, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 0, 25);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(23, 23, 25)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "info" ];
                    CornerRadius = dim(0, 10)
                });
                
                items[ "grey_fill" ] = library:create( "Frame" , {
                    Name = "\0";
                    Parent = items[ "info" ];
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 0, 6);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(23, 23, 25)
                });
                
                items[ "game" ] = library:create( "TextLabel" , {
                    FontFace = fonts.font;
                    Parent = items[ "info" ];
                    TextColor3 = rgb(72, 72, 73);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = cfg.game_name;
                    Name = "\0";
                    Size = dim2(1, 0, 0, 0);
                    AnchorPoint = vec2(0, 0.5);
                    Position = dim2(0, 10, 0.5, -1);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255)
                }); 
                
                items[ "other_info" ] = library:create( "TextLabel" , {
                    Parent = items[ "info" ];
                    RichText = true;
                    Name = "\0";
                    TextColor3 = themes.preset.accent;
                    BorderColor3 = rgb(0, 0, 0);
                    Text = '<font color="rgb(72, 72, 73)"> Join the Discord: https://discord.gg/jTX2HPTRjy</font>';
                    Size = dim2(1, 0, 0, 0);
                    Position = dim2(0, -10, 0.5, -1);
                    AnchorPoint = vec2(0, 0.5);
                    BorderSizePixel = 0;
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Right;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    FontFace = fonts.font;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255)
                }); library:apply_theme(items[ "other_info" ], "accent", "TextColor3");        
            end 

            do -- Other
                library:draggify(items[ "main" ])
                library:resizify(items[ "main" ])
                                -- responsive scale + center
                do
                    local uiScale = Instance.new("UIScale")
                    uiScale.Parent = items[ "main" ]

                    local function fitWindow()
                        local vp = camera.ViewportSize
                        local baseW, baseH = cfg.size.X.Offset, cfg.size.Y.Offset
                        local s = math.min(1, (vp.X * 0.95) / baseW, (vp.Y * 0.95) / baseH)
                        uiScale.Scale = s
                        items[ "main" ].Position = dim_offset((vp.X - baseW * s) / 2, (vp.Y - baseH * s) / 2 + 40)
                    end

                    fitWindow()
                    camera:GetPropertyChangedSignal("ViewportSize"):Connect(fitWindow)
                end
            end 

            function cfg.toggle_menu(bool) 
                -- WIP 
                -- if cfg.tween then 
                --     cfg.tween:Cancel()
                -- end 

                -- items[ "main" ].Size = dim2(items[ "main" ].Size.Scale.X, items[ "main" ].Size.Offset.X - 20, items[ "main" ].Size.Scale.Y, items[ "main" ].Size.Offset.Y - 20)
                -- library:tween(items[ "tab_holder" ], {Size = dim2(1, -196, 1, -81)}, Enum.EasingStyle.Quad, 0.4)
                -- cfg.tween = 
                
                library[ "items" ].Enabled = bool
            end 
                
            return setmetatable(cfg, library)
        end 

        function library:tab(properties)
            local cfg = {
                name = properties.name or properties.Name or "visuals"; 
                icon = properties.icon or properties.Icon or "http://www.roblox.com/asset/?id=6034767608";
                
                -- multi 
                tabs = properties.tabs or properties.Tabs or {"Main", "Misc.", "Settings"};
                pages = {}; -- data store for multi sections
                current_multi; 
                
                items = {};
            } 

            local items = cfg.items; do 
                items[ "tab_holder" ] = library:create( "Frame" , {
                    Parent = library.cache;
                    Name = "\0";
                    Visible = false;
                    BackgroundTransparency = 1;
                    Position = dim2(0, 196, 0, 56);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -216, 1, -101);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                -- Tab buttons 
                    items[ "button" ] = library:create( "TextButton" , {
                        FontFace = fonts.font;
                        TextColor3 = rgb(255, 255, 255);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "";
                        Parent = self.items[ "button_holder" ];
                        AutoButtonColor = false;
                        BackgroundTransparency = 1;
                        Name = "\0";
                        Size = dim2(1, 0, 0, 35);
                        BorderSizePixel = 0;
                        TextSize = 16;
                        BackgroundColor3 = rgb(29, 29, 29)
                    });
                    
                    items[ "icon" ] = library:create( "ImageLabel" , {
                        ImageColor3 = rgb(72, 72, 73);
                        BorderColor3 = rgb(0, 0, 0);
                        Parent = items[ "button" ];
                        AnchorPoint = vec2(0, 0.5);
                        Image = "http://www.roblox.com/asset/?id=6034767608";
                        BackgroundTransparency = 1;
                        Position = dim2(0, 10, 0.5, 0);
                        Name = "\0";
                        Size = dim2(0, 22, 0, 22);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    }); library:apply_theme(items[ "icon" ], "accent", "ImageColor3");
                    
                    items[ "name" ] = library:create( "TextLabel" , {
                        FontFace = fonts.font;
                        TextColor3 = rgb(72, 72, 73);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = cfg.name;
                        Parent = items[ "button" ];
                        Name = "\0";
                        Size = dim2(0, 0, 1, 0);
                        Position = dim2(0, 40, 0, 0);
                        BackgroundTransparency = 1;
                        TextXAlignment = Enum.TextXAlignment.Left;
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.X;
                        TextSize = 16;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    library:create( "UIPadding" , {
                        Parent = items[ "name" ];
                        PaddingRight = dim(0, 5);
                        PaddingLeft = dim(0, 5)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "button" ];
                        CornerRadius = dim(0, 7)
                    });
                    
                    library:create( "UIStroke" , {
                        Color = rgb(23, 23, 29);
                        Parent = items[ "button" ];
                        Enabled = false;
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                    });
                -- 

                -- Multi Sections
                    items[ "multi_section_button_holder" ] = library:create( "Frame" , {
                        Parent = library.cache;
                        BackgroundTransparency = 1;
                        Name = "\0";
                        Visible = false;
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, 0, 1, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    library:create( "UIListLayout" , {
                        Parent = items[ "multi_section_button_holder" ];
                        Padding = dim(0, 7);
                        SortOrder = Enum.SortOrder.LayoutOrder;
                        FillDirection = Enum.FillDirection.Horizontal
                    });
                    
                    library:create( "UIPadding" , {
                        PaddingTop = dim(0, 8);
                        PaddingBottom = dim(0, 7);
                        Parent = items[ "multi_section_button_holder" ];
                        PaddingRight = dim(0, 7);
                        PaddingLeft = dim(0, 7)
                    });                        

                    for _, section in cfg.tabs do
                        local data = {items = {}} 

                        local multi_items = data.items; do 
                            -- Button
                                multi_items[ "button" ] = library:create( "TextButton" , {
                                    FontFace = fonts.font;
                                    TextColor3 = rgb(255, 255, 255);
                                    BorderColor3 = rgb(0, 0, 0);
                                    AutoButtonColor = false;
                                    Text = "";
                                    Parent = items[ "multi_section_button_holder" ];
                                    Name = "\0";
                                    Size = dim2(0, 0, 0, 39);
                                    BackgroundTransparency = 1;
                                    ClipsDescendants = true;
                                    BorderSizePixel = 0;
                                    AutomaticSize = Enum.AutomaticSize.X;
                                    TextSize = 16;
                                    BackgroundColor3 = rgb(25, 25, 29)
                                });
                                
                                multi_items[ "name" ] = library:create( "TextLabel" , {
                                    FontFace = fonts.font;
                                    TextColor3 = rgb(62, 62, 63);
                                    BorderColor3 = rgb(0, 0, 0);
                                    Text = section;
                                    Parent = multi_items[ "button" ];
                                    Name = "\0";
                                    Size = dim2(0, 0, 1, 0);
                                    BackgroundTransparency = 1;
                                    TextXAlignment = Enum.TextXAlignment.Left;
                                    BorderSizePixel = 0;
                                    AutomaticSize = Enum.AutomaticSize.XY;
                                    TextSize = 16;
                                    BackgroundColor3 = rgb(255, 255, 255)
                                });
                                
                                library:create( "UIPadding" , {
                                    Parent = multi_items[ "name" ];
                                    PaddingRight = dim(0, 5);
                                    PaddingLeft = dim(0, 5)
                                });
                                
                                multi_items[ "accent" ] = library:create( "Frame" , {
                                    BorderColor3 = rgb(0, 0, 0);
                                    AnchorPoint = vec2(0, 1);
                                    Parent = multi_items[ "button" ];
                                    BackgroundTransparency = 1;
                                    Position = dim2(0, 10, 1, 4);
                                    Name = "\0";
                                    Size = dim2(1, -20, 0, 6);
                                    BorderSizePixel = 0;
                                    BackgroundColor3 = themes.preset.accent
                                }); library:apply_theme(multi_items[ "accent" ], "accent", "BackgroundColor3");
                                
                                library:create( "UICorner" , {
                                    Parent = multi_items[ "accent" ];
                                    CornerRadius = dim(0, 999)
                                });
                                
                                library:create( "UIPadding" , {
                                    Parent = multi_items[ "button" ];
                                    PaddingRight = dim(0, 10);
                                    PaddingLeft = dim(0, 10)
                                });
                                
                                library:create( "UICorner" , {
                                    Parent = multi_items[ "button" ];
                                    CornerRadius = dim(0, 7)
                                }); 
                            --

                            -- Tab 
                                multi_items[ "tab" ] = library:create( "Frame" , {
                                    Parent = library.cache;
                                    BackgroundTransparency = 1;
                                    Name = "\0";
                                    BorderColor3 = rgb(0, 0, 0);
                                    Size = dim2(1, -20, 1, -20);
                                    BorderSizePixel = 0;
                                    Visible = false;
                                    BackgroundColor3 = rgb(255, 255, 255)
                                });
                                
                                library:create( "UIListLayout" , {
                                    FillDirection = Enum.FillDirection.Vertical;
                                    HorizontalFlex = Enum.UIFlexAlignment.Fill;
                                    Parent = multi_items[ "tab" ];
                                    Padding = dim(0, 7);
                                    SortOrder = Enum.SortOrder.LayoutOrder;
                                    VerticalFlex = Enum.UIFlexAlignment.Fill
                                });
                                
                                library:create( "UIPadding" , {
                                    PaddingTop = dim(0, 7);
                                    PaddingBottom = dim(0, 7);
                                    Parent = multi_items[ "tab" ];
                                    PaddingRight = dim(0, 7);
                                    PaddingLeft = dim(0, 7)
                                });
                            --
                        end

                        data.text = multi_items[ "name" ]
                        data.accent = multi_items[ "accent" ]
                        data.button = multi_items[ "button" ]
                        data.page = multi_items[ "tab" ]
                        data.parent = setmetatable(data, library):sub_tab({}).items[ "tab_parent" ]
                        
                        -- Old column code
                        -- data.left = multi_items[ "left" ]
                        -- data.right = multi_items[ "right" ]

						function data.open_page()
							local page = cfg.current_multi; 
                            
                            if page and page.text ~= data.text then 
                                self.items[ "global_fade" ].BackgroundTransparency = 0
                                library:tween(self.items[ "global_fade" ], {BackgroundTransparency = 1}, Enum.EasingStyle.Quad, 0.4)
                                
                                local old_size = page.page.Size
                                page.page.Size = dim2(1, -20, 1, -20)
                            end

                            if page then
                                library:tween(page.text, {TextColor3 = rgb(62, 62, 63)})
                                library:tween(page.accent, {BackgroundTransparency = 1})
                                library:tween(page.button, {BackgroundTransparency = 1})

                                page.page.Visible = false
                                page.page.Parent = library[ "cache" ] 
                            end 
                            
                            library:tween(data.text, {TextColor3 = rgb(255, 255, 255)})
                            library:tween(data.accent, {BackgroundTransparency = 0})
                            library:tween(data.button, {BackgroundTransparency = 0})
                            library:tween(data.page, {Size = dim2(1, 0, 1, 0)}, Enum.EasingStyle.Quad, 0.4)

                            data.page.Visible = true
                            data.page.Parent = items["tab_holder"]

                            cfg.current_multi = data

                            library:close_element()
						end

						multi_items[ "button" ].MouseButton1Down:Connect(function()
							data.open_page() 
						end)

						cfg.pages[#cfg.pages + 1] = setmetatable(data, library)
                    end 

                    cfg.pages[1].open_page()
                --
            end 

            function cfg.open_tab() 
                local selected_tab = self.selected_tab
                
                if selected_tab then 
                    if selected_tab[ 4 ] ~= items[ "tab_holder" ] then 
                        self.items[ "global_fade" ].BackgroundTransparency = 0
                        
                        library:tween(self.items[ "global_fade" ], {BackgroundTransparency = 1}, Enum.EasingStyle.Quad, 0.4)
                        selected_tab[ 4 ].Size = dim2(1, -216, 1, -101)
                    end

                    library:tween(selected_tab[ 1 ], {BackgroundTransparency = 1})
                    library:tween(selected_tab[ 2 ], {ImageColor3 = rgb(72, 72, 73)})
                    library:tween(selected_tab[ 3 ], {TextColor3 = rgb(72, 72, 73)})

                    selected_tab[ 4 ].Visible = false
                    selected_tab[ 4 ].Parent = library[ "cache" ]
                    selected_tab[ 5 ].Visible = false
                    selected_tab[ 5 ].Parent = library[ "cache" ]
                end

                library:tween(items[ "button" ], {BackgroundTransparency = 0})
                library:tween(items[ "icon" ], {ImageColor3 = themes.preset.accent})
                library:tween(items[ "name" ], {TextColor3 = rgb(255, 255, 255)})
                library:tween(items[ "tab_holder" ], {Size = dim2(1, -196, 1, -81)}, Enum.EasingStyle.Quad, 0.4)
                
                items[ "tab_holder" ].Visible = true 
                items[ "tab_holder" ].Parent = self.items[ "main" ]
                items[ "multi_section_button_holder" ].Visible = true 
                items[ "multi_section_button_holder" ].Parent = self.items[ "multi_holder" ]

                self.selected_tab = {
                    items[ "button" ];
                    items[ "icon" ];
                    items[ "name" ];
                    items[ "tab_holder" ];
                    items[ "multi_section_button_holder" ];
                }

                library:close_element()
            end

            items[ "button" ].MouseButton1Down:Connect(function()
                cfg.open_tab()
            end)
            
            if not self.selected_tab then 
                cfg.open_tab(true) 
            end

            return unpack(cfg.pages)
        end

        function library:seperator(properties)
            local cfg = {items = {}, name = properties.Name or properties.name or "General"}

            local items = cfg.items do 
                items[ "name" ] = library:create( "TextLabel" , {
                    FontFace = fonts.font;
                    TextColor3 = rgb(72, 72, 73);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = cfg.name;
                    Parent = self.items[ "button_holder" ];
                    Name = "\0";
                    Size = dim2(1, 0, 0, 0);
                    Position = dim2(0, 40, 0, 0);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    BorderSizePixel = 0; 
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 16;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                library:create( "UIPadding" , {
                    Parent = items[ "name" ];
                    PaddingRight = dim(0, 5);
                    PaddingLeft = dim(0, 5)
                });                
            end;    

            return setmetatable(cfg, library)
        end 

        -- Miscellaneous 
            function library:column(properties) 
                local cfg = {items = {}, size = properties.size or 1}

                local items = cfg.items; do     
                    items[ "column" ] = library:create( "ScrollingFrame" , {
                        Parent = self[ "parent" ] or self.items["tab_parent"];
                        BackgroundTransparency = 1;
                        Name = "\0";
                        ScrollBarThickness = 4;
ScrollBarImageColor3 = rgb(155, 150, 219);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(0, 0, cfg.size, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    library:create( "UIPadding" , {
                        PaddingBottom = dim(0, 10);
                        Parent = items[ "column" ]
                    });
                    
                    library:create( "UIListLayout" , {
                        Parent = items[ "column" ];
                        HorizontalFlex = Enum.UIFlexAlignment.Fill;
                        Padding = dim(0, 10);
                        FillDirection = Enum.FillDirection.Vertical;
                        SortOrder = Enum.SortOrder.LayoutOrder
                    });
                end 

                return setmetatable(cfg, library)
            end 

            function library:sub_tab(properties) 
                local cfg = {items = {}, order = properties.order or 0; size = properties.size or 1}

                local items = cfg.items; do 
                    items[ "tab_parent" ] = library:create( "Frame" , {
                        Parent = self.items[ "tab" ];
                        BackgroundTransparency = 1;
                        Name = "\0";
                        Size = dim2(0,0,cfg.size,0);
                        BorderColor3 = rgb(0, 0, 0);
                        BorderSizePixel = 0;
                        Visible = true;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    library:create( "UIListLayout" , {
                        FillDirection = Enum.FillDirection.Horizontal;
                        HorizontalFlex = Enum.UIFlexAlignment.Fill;
                        VerticalFlex = Enum.UIFlexAlignment.Fill;
                        Parent = items[ "tab_parent" ];
                        Padding = dim(0, 7);
                        SortOrder = Enum.SortOrder.LayoutOrder;
                    });
                end

                return setmetatable(cfg, library)
            end 
        --

        function library:section(properties)
            local cfg = {
                name = properties.name or properties.Name or "section"; 
                side = properties.side or properties.Side or "left";
                default = properties.default or properties.Default or false;
                size = properties.size or properties.Size or self.size or 0.5; 
                icon = properties.icon or properties.Icon or "http://www.roblox.com/asset/?id=6022668898";
                fading_toggle = properties.fading or properties.Fading or false;
                items = {};
            };
            
            local items = cfg.items; do 
                items[ "outline" ] = library:create( "Frame" , {
                    Name = "\0";
                    Parent = self.items[ "column" ];
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 0, cfg.size, -3);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(25, 25, 29)
                });

                library:create( "UICorner" , {
                    Parent = items[ "outline" ];
                    CornerRadius = dim(0, 7)
                });
                
                items[ "inline" ] = library:create( "Frame" , {
                    Parent = items[ "outline" ];
                    Name = "\0";
                    Position = dim2(0, 1, 0, 1);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -2, 1, -2);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(22, 22, 24)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "inline" ];
                    CornerRadius = dim(0, 7)
                });
                
                items[ "scrolling" ] = library:create( "ScrollingFrame" , {
                    ScrollBarImageColor3 = rgb(44, 44, 46);
                    Active = true;
                    AutomaticCanvasSize = Enum.AutomaticSize.Y;
                    ScrollBarThickness = 2;
                    Parent = items[ "inline" ];
                    Name = "\0";
                    Size = dim2(1, 0, 1, -40);
                    BackgroundTransparency = 1;
                    Position = dim2(0, 0, 0, 35);
                    BackgroundColor3 = rgb(255, 255, 255);
                    BorderColor3 = rgb(0, 0, 0);
                    BorderSizePixel = 0;
                    CanvasSize = dim2(0, 0, 0, 0)
                });
                
                items[ "elements" ] = library:create( "Frame" , {
                    BorderColor3 = rgb(0, 0, 0);
                    Parent = items[ "scrolling" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Position = dim2(0, 10, 0, 10);
                    Size = dim2(1, -20, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                library:create( "UIListLayout" , {
                    Parent = items[ "elements" ];
                    Padding = dim(0, 10);
                    SortOrder = Enum.SortOrder.LayoutOrder
                });
                
                library:create( "UIPadding" , {
                    PaddingBottom = dim(0, 15);
                    Parent = items[ "elements" ]
                });
                
                items[ "button" ] = library:create( "TextButton" , {
                    FontFace = fonts.font;
                    TextColor3 = rgb(255, 255, 255);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = "";
                    AutoButtonColor = false;
                    Parent = items[ "outline" ];
                    Name = "\0";
                    Position = dim2(0, 1, 0, 1);
                    Size = dim2(1, -2, 0, 35);
                    BorderSizePixel = 0;
                    TextSize = 16;
                    BackgroundColor3 = rgb(19, 19, 21)
                });
                
                library:create( "UIStroke" , {
                    Color = rgb(23, 23, 29);
                    Parent = items[ "button" ];
                    Enabled = false;
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "button" ];
                    CornerRadius = dim(0, 7)
                });
                
                items[ "Icon" ] = library:create( "ImageLabel" , {
                    ImageColor3 = themes.preset.accent;
                    BorderColor3 = rgb(0, 0, 0);
                    Parent = items[ "button" ];
                    AnchorPoint = vec2(0, 0.5);
                    Image = cfg.icon;
                    BackgroundTransparency = 1;
                    Position = dim2(0, 10, 0.5, 0);
                    Name = "\0";
                    Size = dim2(0, 22, 0, 22);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                }); library:apply_theme(items[ "Icon" ], "accent", "ImageColor3");
                
                items[ "section_title" ] = library:create( "TextLabel" , {
                    FontFace = fonts.font;
                    TextColor3 = rgb(255, 255, 255);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = cfg.name;
                    Parent = items[ "button" ];
                    Name = "\0";
                    Size = dim2(0, 0, 1, 0);
                    Position = dim2(0, 40, 0, -1);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.X;
                    TextSize = 16;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                library:create( "Frame" , {
                    AnchorPoint = vec2(0, 1);
                    Parent = items[ "button" ];
                    Position = dim2(0, 0, 1, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 0, 1);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(36, 36, 37)
                });
                
                if cfg.fading_toggle then 
                    items[ "toggle" ] = library:create( "TextButton" , {
                        FontFace = fonts.small;
                        TextColor3 = rgb(0, 0, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        AutoButtonColor = false;
                        Text = "";
                        AnchorPoint = vec2(1, 0.5);
                        Parent = items[ "button" ];
                        Name = "\0";
                        Position = dim2(1, -9, 0.5, 0);
                        Size = dim2(0, 36, 0, 18);
                        BorderSizePixel = 0;
                        TextSize = 14;
                        BackgroundColor3 = rgb(58, 58, 62)
                    });  library:apply_theme(items[ "toggle" ], "accent", "BackgroundColor3");
                    
                    library:create( "UICorner" , {
                        Parent = items[ "toggle" ];
                        CornerRadius = dim(0, 999)
                    });
                    
                    items[ "toggle_outline" ] = library:create( "Frame" , {
                        Parent = items[ "toggle" ];
                        Size = dim2(1, -2, 1, -2);
                        Name = "\0";
                        BorderMode = Enum.BorderMode.Inset;
                        BorderColor3 = rgb(0, 0, 0);
                        Position = dim2(0, 1, 0, 1);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(50, 50, 50)
                    });  library:apply_theme(items[ "toggle_outline" ], "accent", "BackgroundColor3");
                    
                    library:create( "UICorner" , {
                        Parent = items[ "toggle_outline" ];
                        CornerRadius = dim(0, 999)
                    });
                    
                    library:create( "UIGradient" , {
                        Color = rgbseq{rgbkey(0, rgb(211, 211, 211)), rgbkey(1, rgb(211, 211, 211))};
                        Parent = items[ "toggle_outline" ]
                    });
                    
                    items[ "toggle_circle" ] = library:create( "Frame" , {
                        Parent = items[ "toggle_outline" ];
                        Name = "\0";
                        Position = dim2(0, 2, 0, 2);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(0, 12, 0, 12);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(86, 86, 88)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "toggle_circle" ];
                        CornerRadius = dim(0, 999)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "outline" ];
                        CornerRadius = dim(0, 7)
                    });
                
                    items[ "fade" ] = library:create( "Frame" , {
                        Parent = items[ "outline" ];
                        BackgroundTransparency = 0.800000011920929;
                        Name = "\0";
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, 0, 1, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(0, 0, 0)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "fade" ];
                        CornerRadius = dim(0, 7)
                    });
                end 
            end;

            if cfg.fading_toggle then
                items[ "button" ].MouseButton1Click:Connect(function()
                    cfg.default = not cfg.default 
                    cfg.toggle_section(cfg.default) 
                end)

                function cfg.toggle_section(bool)
                    library:tween(items[ "toggle" ], {BackgroundColor3 = bool and themes.preset.accent or rgb(58, 58, 62)}, Enum.EasingStyle.Quad)
                    library:tween(items[ "toggle_outline" ], {BackgroundColor3 = bool and themes.preset.accent or rgb(50, 50, 50)}, Enum.EasingStyle.Quad)
                    library:tween(items[ "toggle_circle" ], {BackgroundColor3 = bool and rgb(255, 255, 255) or rgb(86, 86, 88), Position = bool and dim2(1, -14, 0, 2) or dim2(0, 2, 0, 2)}, Enum.EasingStyle.Quad)
                    library:tween(items[ "fade" ], {BackgroundTransparency = bool and 1 or 0.8}, Enum.EasingStyle.Quad)
                end 
            end 

            return setmetatable(cfg, library)
        end  

        function library:toggle(options) 
            local rand = math.random(1, 2) 
            local cfg = {
                enabled = options.enabled or nil,
                name = options.name or "Toggle",
                info = options.info or nil,
                flag = options.flag or library:next_flag(),
                
                type = options.type and string.lower(options.type) or rand == 1 and "toggle" or "checkbox"; -- "toggle", "checkbox"

                default = options.default or false,
                folding = options.folding or false, 
                callback = options.callback or function() end,

                items = {};
                seperator = options.seperator or options.Seperator or false;
            }

            flags[cfg.flag] = cfg.default

            local items = cfg.items; do
                items[ "toggle" ] = library:create( "TextButton" , {
                    FontFace = fonts.small;
                    TextColor3 = rgb(0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = "";
                    Parent = self.items[ "elements" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Size = dim2(1, 0, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                items[ "name" ] = library:create( "TextLabel" , {
                    FontFace = fonts.small;
                    TextColor3 = rgb(245, 245, 245);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = cfg.name;
                    Parent = items[ "toggle" ];
                    Name = "\0";
                    Size = dim2(1, 0, 0, 0);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 16;
                    BackgroundColor3 = rgb(255, 255, 255)
                });

                if cfg.info then 
                    items[ "info" ] = library:create( "TextLabel" , {
                        FontFace = fonts.small;
                        TextColor3 = rgb(130, 130, 130);
                        BorderColor3 = rgb(0, 0, 0);
                        TextWrapped = true;
                        Text = cfg.info;
                        Parent = items[ "toggle" ];
                        Name = "\0";
                        Position = dim2(0, 5, 0, 17);
                        Size = dim2(1, -10, 0, 0);
                        BackgroundTransparency = 1;
                        TextXAlignment = Enum.TextXAlignment.Left;
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.XY;
                        TextSize = 16;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                end 
                
                library:create( "UIPadding" , {
                    Parent = items[ "name" ];
                    PaddingRight = dim(0, 5);
                    PaddingLeft = dim(0, 5)
                });
                
                items[ "right_components" ] = library:create( "Frame" , {
                    Parent = items[ "toggle" ];
                    Name = "\0";
                    Position = dim2(1, 0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 0, 1, 0);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                library:create( "UIListLayout" , {
                    FillDirection = Enum.FillDirection.Horizontal;
                    HorizontalAlignment = Enum.HorizontalAlignment.Right;
                    Parent = items[ "right_components" ];
                    Padding = dim(0, 9);
                    SortOrder = Enum.SortOrder.LayoutOrder
                });
                
                -- Toggle
                    if cfg.type == "checkbox" then 
                        items[ "toggle_button" ] = library:create( "TextButton" , {
                            FontFace = fonts.small;
                            TextColor3 = rgb(0, 0, 0);
                            BorderColor3 = rgb(0, 0, 0);
                            Text = "";
                            LayoutOrder = 2;
                            AutoButtonColor = false;
                            AnchorPoint = vec2(1, 0);
                            Parent = items[ "right_components" ];
                            Name = "\0";
                            Position = dim2(1, 0, 0, 0);
                            Size = dim2(0, 16, 0, 16);
                            BorderSizePixel = 0;
                            TextSize = 14;
                            BackgroundColor3 = rgb(67, 67, 68)
                        }); library:apply_theme(items[ "toggle_button" ], "accent", "BackgroundColor3");
                        
                        library:create( "UICorner" , {
                            Parent = items[ "toggle_button" ];
                            CornerRadius = dim(0, 4)
                        });
                        
                        items[ "outline" ] = library:create( "Frame" , {
                            Parent = items[ "toggle_button" ];
                            Size = dim2(1, -2, 1, -2);
                            Name = "\0";
                            BorderMode = Enum.BorderMode.Inset;
                            BorderColor3 = rgb(0, 0, 0);
                            Position = dim2(0, 1, 0, 1);
                            BorderSizePixel = 0;
                            BackgroundColor3 = rgb(22, 22, 24)
                        }); library:apply_theme(items[ "outline" ], "accent", "BackgroundColor3");
                        
                        items[ "tick" ] = library:create( "ImageLabel" , {
                            ImageTransparency = 1;
                            BorderColor3 = rgb(0, 0, 0);
                            Image = "rbxassetid://111862698467575";
                            BackgroundTransparency = 1;
                            Position = dim2(0, -1, 0, 0);
                            Parent = items[ "outline" ];
                            Size = dim2(1, 2, 1, 2);
                            BorderSizePixel = 0;
                            BackgroundColor3 = rgb(255, 255, 255);
                            ZIndex = 1;
                        });

                        library:create( "UICorner" , {
                            Parent = items[ "outline" ];
                            CornerRadius = dim(0, 4)
                        });
                        
                        library:create( "UIGradient" , {
                            Enabled = false;
                            Parent = items[ "outline" ];
                            Color = rgbseq{rgbkey(0, rgb(211, 211, 211)), rgbkey(1, rgb(211, 211, 211))}
                        });  
                    else 
                        items[ "toggle_button" ] = library:create( "TextButton" , {
                            FontFace = fonts.font;
                            TextColor3 = rgb(0, 0, 0);
                            BorderColor3 = rgb(0, 0, 0);
                            Text = "";
                            LayoutOrder = 2;
                            AnchorPoint = vec2(1, 0.5);
                            Parent = items[ "right_components" ];
                            Name = "\0";
                            Position = dim2(1, -9, 0.5, 0);
                            Size = dim2(0, 36, 0, 18);
                            BorderSizePixel = 0;
                            TextSize = 14;
                            BackgroundColor3 = themes.preset.accent
                        }); library:apply_theme(items[ "toggle_button" ], "accent", "BackgroundColor3");
                        
                        library:create( "UICorner" , {
                            Parent = items[ "toggle_button" ];
                            CornerRadius = dim(0, 999)
                        });
                        
                        items[ "inline" ] = library:create( "Frame" , {
                            Parent = items[ "toggle_button" ];
                            Size = dim2(1, -2, 1, -2);
                            Name = "\0";
                            BorderMode = Enum.BorderMode.Inset;
                            BorderColor3 = rgb(0, 0, 0);
                            Position = dim2(0, 1, 0, 1);
                            BorderSizePixel = 0;
                            BackgroundColor3 = themes.preset.accent
                        }); library:apply_theme(items[ "inline" ], "accent", "BackgroundColor3");
                        
                        library:create( "UICorner" , {
                            Parent = items[ "inline" ];
                            CornerRadius = dim(0, 999)
                        });
                        
                        library:create( "UIGradient" , {
                            Color = rgbseq{rgbkey(0, rgb(211, 211, 211)), rgbkey(1, rgb(211, 211, 211))};
                            Parent = items[ "inline" ]
                        });
                        
                        items[ "circle" ] = library:create( "Frame" , {
                            Parent = items[ "inline" ];
                            Name = "\0";
                            Position = dim2(1, -14, 0, 2);
                            BorderColor3 = rgb(0, 0, 0);
                            Size = dim2(0, 12, 0, 12);
                            BorderSizePixel = 0;
                            BackgroundColor3 = rgb(255, 255, 255)
                        });
                        
                        library:create( "UICorner" , {
                            Parent = items[ "circle" ];
                            CornerRadius = dim(0, 999)
                        });                        
                    end 
                --                
            end;
            
            function cfg.set(bool)
                if cfg.type == "checkbox" then 
                    library:tween(items[ "tick" ], {Rotation = bool and 0 or 45, ImageTransparency = bool and 0 or 1})
                    library:tween(items[ "toggle_button" ], {BackgroundColor3 = bool and themes.preset.accent or rgb(67, 67, 68)})
                    library:tween(items[ "outline" ], {BackgroundColor3 = bool and themes.preset.accent or rgb(22, 22, 24)})
                else
                    library:tween(items[ "toggle_button" ], {BackgroundColor3 = bool and themes.preset.accent or rgb(58, 58, 62)}, Enum.EasingStyle.Quad)
                    library:tween(items[ "inline" ], {BackgroundColor3 = bool and themes.preset.accent or rgb(50, 50, 50)}, Enum.EasingStyle.Quad)
                    library:tween(items[ "circle" ], {BackgroundColor3 = bool and rgb(255, 255, 255) or rgb(86, 86, 88), Position = bool and dim2(1, -14, 0, 2) or dim2(0, 2, 0, 2)}, Enum.EasingStyle.Quad)
                end

                cfg.callback(bool)

                if cfg.folding then 
                    elements.Visible = bool
                end

                flags[cfg.flag] = bool
            end 
            
            items[ "toggle" ].MouseButton1Click:Connect(function()
                cfg.enabled = not cfg.enabled 
                cfg.set(cfg.enabled)
            end)

            items[ "toggle_button" ].MouseButton1Click:Connect(function()
                cfg.enabled = not cfg.enabled 
                cfg.set(cfg.enabled)
            end)
            
            if cfg.seperator then -- ok bro my lua either sucks or this was a pain in the ass to make (simple if statement aswell 💔)
                library:create( "Frame" , {
                    AnchorPoint = vec2(0, 1);
                    Parent = self.items[ "elements" ];
                    Position = dim2(0, 0, 1, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 1, 0, 1);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(36, 36, 37)
                });
            end

            cfg.set(cfg.default)

            config_flags[cfg.flag] = cfg.set

            return setmetatable(cfg, library)
        end 
        
        function library:slider(options) 
            local cfg = {
                name = options.name or nil,
                suffix = options.suffix or "",
                flag = options.flag or library:next_flag(),
                callback = options.callback or function() end, 
                info = options.info or nil; 

                -- value settings
                min = options.min or options.minimum or 0,
                max = options.max or options.maximum or 100,
                intervals = options.interval or options.decimal or 1,
                default = options.default or 10,
                value = options.default or 10, 
                seperator = options.seperator or options.Seperator or true;

                dragging = false,
                items = {}
            } 

            flags[cfg.flag] = cfg.default

            local items = cfg.items; do
                items[ "slider_object" ] = library:create( "TextButton" , {
                    FontFace = fonts.small;
                    TextColor3 = rgb(0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = "";
                    Parent = self.items[ "elements" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Size = dim2(1, 0, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                items[ "name" ] = library:create( "TextLabel" , {
                    FontFace = fonts.small;
                    TextColor3 = rgb(245, 245, 245);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = cfg.name;
                    Parent = items[ "slider_object" ];
                    Name = "\0";
                    Size = dim2(1, 0, 0, 0);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 16;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                if cfg.info then 
                    items[ "info" ] = library:create( "TextLabel" , {
                        FontFace = fonts.small;
                        TextColor3 = rgb(130, 130, 130);
                        BorderColor3 = rgb(0, 0, 0);
                        TextWrapped = true;
                        Text = cfg.info;
                        Parent = items[ "slider_object" ];
                        Name = "\0";
                        Position = dim2(0, 5, 0, 37);
                        Size = dim2(1, -10, 0, 0);
                        BackgroundTransparency = 1;
                        TextXAlignment = Enum.TextXAlignment.Left;
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.XY;
                        TextSize = 16;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                end 

                library:create( "UIPadding" , {
                    Parent = items[ "name" ];
                    PaddingRight = dim(0, 5);
                    PaddingLeft = dim(0, 5)
                });
                
                items[ "right_components" ] = library:create( "Frame" , {
                    Parent = items[ "slider_object" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Position = dim2(0, 4, 0, 23);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 0, 12);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                library:create( "UIListLayout" , {
                    Parent = items[ "right_components" ];
                    Padding = dim(0, 7);
                    SortOrder = Enum.SortOrder.LayoutOrder;
                    FillDirection = Enum.FillDirection.Horizontal
                });
                
                items[ "slider" ] = library:create( "TextButton" , {
                    FontFace = fonts.small;
                    TextColor3 = rgb(0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = "";
                    AutoButtonColor = false;
                    AnchorPoint = vec2(1, 0);
                    Parent = items[ "right_components" ];
                    Name = "\0";
                    Position = dim2(1, 0, 0, 0);
                    Size = dim2(1, -4, 0, 4);
                    BorderSizePixel = 0;
                    TextSize = 14;
                    BackgroundColor3 = rgb(33, 33, 35)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "slider" ];
                    CornerRadius = dim(0, 999)
                });
                
                items[ "fill" ] = library:create( "Frame" , {
                    Name = "\0";
                    Parent = items[ "slider" ];
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0.5, 0, 0, 4);
                    BorderSizePixel = 0;
                    BackgroundColor3 = themes.preset.accent
                });  library:apply_theme(items[ "fill" ], "accent", "BackgroundColor3");
                
                library:create( "UICorner" , {
                    Parent = items[ "fill" ];
                    CornerRadius = dim(0, 999)
                });
                
                items[ "circle" ] = library:create( "Frame" , {
                    AnchorPoint = vec2(0.5, 0.5);
                    Parent = items[ "fill" ];
                    Name = "\0";
                    Position = dim2(1, 0, 0.5, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 12, 0, 12);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(244, 244, 244)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "circle" ];
                    CornerRadius = dim(0, 999)
                });
                
                library:create( "UIPadding" , {
                    Parent = items[ "right_components" ];
                    PaddingTop = dim(0, 4)
                });
                
                items[ "value" ] = library:create( "TextLabel" , {
                    FontFace = fonts.small;
                    TextColor3 = rgb(72, 72, 73);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = "50%";
                    Parent = items[ "slider_object" ];
                    Name = "\0";
                    Size = dim2(1, 0, 0, 0);
                    Position = dim2(0, 6, 0, 0);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Right;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 16;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                library:create( "UIPadding" , {
                    Parent = items[ "value" ];
                    PaddingRight = dim(0, 5);
                    PaddingLeft = dim(0, 5)
                });                
            end 

            function cfg.set(value)
                cfg.value = clamp(library:round(value, cfg.intervals), cfg.min, cfg.max)

                library:tween(items[ "fill" ], {Size = dim2((cfg.value - cfg.min) / (cfg.max - cfg.min), cfg.value == cfg.min and 0 or -4, 0, 2)}, Enum.EasingStyle.Linear, 0.05)
                items[ "value" ].Text = tostring(cfg.value) .. cfg.suffix

                flags[cfg.flag] = cfg.value
                cfg.callback(flags[cfg.flag])
            end

            items[ "slider" ].MouseButton1Down:Connect(function()
                cfg.dragging = true 
                library:tween(items[ "value" ], {TextColor3 = rgb(255, 255, 255)}, Enum.EasingStyle.Quad, 0.2)
            end)

            library:connection(uis.InputChanged, function(input)
                if cfg.dragging and input.UserInputType == Enum.UserInputType.MouseMovement then 
                    local size_x = (input.Position.X - items[ "slider" ].AbsolutePosition.X) / items[ "slider" ].AbsoluteSize.X
                    local value = ((cfg.max - cfg.min) * size_x) + cfg.min
                    cfg.set(value)
                end
            end)

            library:connection(uis.InputEnded, function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    cfg.dragging = false
                    library:tween(items[ "value" ], {TextColor3 = rgb(72, 72, 73)}, Enum.EasingStyle.Quad, 0.2) 
                end 
            end)

            if cfg.seperator then 
                library:create( "Frame" , {
                    AnchorPoint = vec2(0, 1);
                    Parent = self.items[ "elements" ];
                    Position = dim2(0, 0, 1, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 1, 0, 1);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(36, 36, 37)
                });
            end 

            cfg.set(cfg.default)
            config_flags[cfg.flag] = cfg.set

            return setmetatable(cfg, library)
        end 

        function library:dropdown(options) 
            local cfg = {
                name = options.name or nil;
                info = options.info or nil;
                flag = options.flag or library:next_flag();
                options = options.items or {""};
                callback = options.callback or function() end;
                multi = options.multi or false;
                scrolling = options.scrolling or false;

                width = options.width or 130;

                -- Ignore these 
                open = false;
                option_instances = {};
                multi_items = {};
                ignore = options.ignore or false;
                items = {};
                y_size;
                seperator = options.seperator or options.Seperator or true;
            }   

            cfg.default = options.default or (cfg.multi and {cfg.items[1]}) or cfg.items[1] or "None"
            flags[cfg.flag] = cfg.default

            local items = cfg.items; do 
                -- Element
                    items[ "dropdown_object" ] = library:create( "TextButton" , {
                        FontFace = fonts.small;
                        TextColor3 = rgb(0, 0, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "";
                        Parent = self.items[ "elements" ];
                        Name = "\0";
                        BackgroundTransparency = 1;
                        Size = dim2(1, 0, 0, 0);
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.Y;
                        TextSize = 14;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    items[ "name" ] = library:create( "TextLabel" , {
                        FontFace = fonts.small;
                        TextColor3 = rgb(245, 245, 245);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = cfg.name or "Dropdown";
                        Parent = items[ "dropdown_object" ];
                        Name = "\0";
                        Size = dim2(1, 0, 0, 0);
                        BackgroundTransparency = 1;
                        TextXAlignment = Enum.TextXAlignment.Left;
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.XY;
                        TextSize = 16;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    if cfg.info then 
                        items[ "info" ] = library:create( "TextLabel" , {
                            FontFace = fonts.small;
                            TextColor3 = rgb(130, 130, 130);
                            BorderColor3 = rgb(0, 0, 0);
                            TextWrapped = true;
                            Text = cfg.info;
                            Parent = items[ "dropdown_object" ];
                            Name = "\0";
                            Position = dim2(0, 5, 0, 17);
                            Size = dim2(1, -10, 0, 0);
                            BackgroundTransparency = 1;
                            TextXAlignment = Enum.TextXAlignment.Left;
                            BorderSizePixel = 0;
                            AutomaticSize = Enum.AutomaticSize.XY;
                            TextSize = 16;
                            BackgroundColor3 = rgb(255, 255, 255)
                        });
                    end 

                    library:create( "UIPadding" , {
                        Parent = items[ "name" ];
                        PaddingRight = dim(0, 5);
                        PaddingLeft = dim(0, 5)
                    });
                    
                    items[ "right_components" ] = library:create( "Frame" , {
                        Parent = items[ "dropdown_object" ];
                        Name = "\0";
                        Position = dim2(1, 0, 0, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(0, 0, 1, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    library:create( "UIListLayout" , {
                        FillDirection = Enum.FillDirection.Horizontal;
                        HorizontalAlignment = Enum.HorizontalAlignment.Right;
                        Parent = items[ "right_components" ];
                        Padding = dim(0, 7);
                        SortOrder = Enum.SortOrder.LayoutOrder
                    });
                    
                    items[ "dropdown" ] = library:create( "TextButton" , {
                        FontFace = fonts.small;
                        TextColor3 = rgb(0, 0, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "";
                        AutoButtonColor = false;
                        AnchorPoint = vec2(1, 0);
                        Parent = items[ "right_components" ];
                        Name = "\0";
                        Position = dim2(1, 0, 0, 0);
                        Size = dim2(0, cfg.width, 0, 16);
                        BorderSizePixel = 0;
                        TextSize = 14;
                        BackgroundColor3 = rgb(33, 33, 35)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "dropdown" ];
                        CornerRadius = dim(0, 4)
                    });
                    
                    items[ "sub_text" ] = library:create( "TextLabel" , {
                        FontFace = fonts.small;
                        TextColor3 = rgb(86, 86, 87);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "awdawdawdawdawdawdawdaw";
                        Parent = items[ "dropdown" ];
                        Name = "\0";
                        Size = dim2(1, -12, 0, 0);
                        BorderSizePixel = 0;
                        BackgroundTransparency = 1;
                        TextXAlignment = Enum.TextXAlignment.Left;
                        TextTruncate = Enum.TextTruncate.AtEnd;
                        AutomaticSize = Enum.AutomaticSize.Y;
                        TextSize = 14;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    library:create( "UIPadding" , {
                        Parent = items[ "sub_text" ];
                        PaddingTop = dim(0, 1);
                        PaddingRight = dim(0, 5);
                        PaddingLeft = dim(0, 5)
                    });
                    
                    items[ "indicator" ] = library:create( "ImageLabel" , {
                        ImageColor3 = rgb(86, 86, 87);
                        BorderColor3 = rgb(0, 0, 0);
                        Parent = items[ "dropdown" ];
                        AnchorPoint = vec2(1, 0.5);
                        Image = "rbxassetid://101025591575185";
                        BackgroundTransparency = 1;
                        Position = dim2(1, -5, 0.5, 0);
                        Name = "\0";
                        Size = dim2(0, 12, 0, 12);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                -- 

                -- Element Holder
                    items[ "dropdown_holder" ] = library:create( "Frame" , {
                        BorderColor3 = rgb(0, 0, 0);
                        Parent = library[ "items" ];
                        Name = "\0";
                        Visible = true;
                        BackgroundTransparency = 1;
                        Size = dim2(0, 0, 0, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(0, 0, 0);
                        ZIndex = 10;
                    });
                    
                    items[ "outline" ] = library:create( "Frame" , {
                        Parent = items[ "dropdown_holder" ];
                        Size = dim2(1, 0, 1, 0);
                        ClipsDescendants = true;
                        BorderColor3 = rgb(0, 0, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(33, 33, 35);
                        ZIndex = 10;
                    });
                    
                    library:create( "UIPadding" , {
                        PaddingBottom = dim(0, 6);
                        PaddingTop = dim(0, 3);
                        PaddingLeft = dim(0, 3);
                        Parent = items[ "outline" ]
                    });
                    
                    library:create( "UIListLayout" , {
                        Parent = items[ "outline" ];
                        Padding = dim(0, 5);
                        SortOrder = Enum.SortOrder.LayoutOrder
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "outline" ];
                        CornerRadius = dim(0, 4)
                    });
                -- 
            end 

            function cfg.render_option(text)
                local button = library:create( "TextButton" , {
                    FontFace = fonts.small;
                    TextColor3 = rgb(72, 72, 73);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = text;
                    Parent = items[ "outline" ];
                    Name = "\0";
                    Size = dim2(1, -12, 0, 0);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255);
                    ZIndex = 10;
                }); library:apply_theme(button, "accent", "TextColor3");
                
                library:create( "UIPadding" , {
                    Parent = button;
                    PaddingTop = dim(0, 1);
                    PaddingRight = dim(0, 5);
                    PaddingLeft = dim(0, 5)
                });
                
                return button
            end
            
            function cfg.set_visible(bool)
                local a = bool and cfg.y_size or 0
                library:tween(items[ "dropdown_holder" ], {Size = dim_offset(items[ "dropdown" ].AbsoluteSize.X, a)})

                items[ "dropdown_holder" ].Position = dim2(0, items[ "dropdown" ].AbsolutePosition.X, 0, items[ "dropdown" ].AbsolutePosition.Y + 80)
                if not (self.sanity and library.current_open == self) then 
                    library:close_element(cfg)
                end
            end
            
            function cfg.set(value)
                local selected = {}
                local isTable = type(value) == "table"

                for _, option in cfg.option_instances do 
                    if option.Text == value or (isTable and find(value, option.Text)) then 
                        insert(selected, option.Text)
                        cfg.multi_items = selected
                        option.TextColor3 = themes.preset.accent
                    else
                        option.TextColor3 = rgb(72, 72, 73)
                    end
                end

                items[ "sub_text" ].Text = isTable and concat(selected, ", ") or selected[1] or ""
                flags[cfg.flag] = isTable and selected or selected[1]
                
                cfg.callback(flags[cfg.flag]) 
            end
            
            function cfg.refresh_options(list) 
                cfg.y_size = 0

                for _, option in cfg.option_instances do 
                    option:Destroy() 
                end
                
                cfg.option_instances = {} 

                for _, option in list do 
                    local button = cfg.render_option(option)
                    cfg.y_size += button.AbsoluteSize.Y + 6 -- super annoying manual sizing but oh well
                    insert(cfg.option_instances, button)
                    
                    button.MouseButton1Down:Connect(function()
                        if cfg.multi then 
                            local selected_index = find(cfg.multi_items, button.Text)
                            
                            if selected_index then 
                                remove(cfg.multi_items, selected_index)
                            else
                                insert(cfg.multi_items, button.Text)
                            end
                            
                            cfg.set(cfg.multi_items) 				
                        else 
                            cfg.set_visible(false)
                            cfg.open = false 
                            
                            cfg.set(button.Text)
                        end
                    end)
                end
            end

            items[ "dropdown" ].MouseButton1Click:Connect(function()
                cfg.open = not cfg.open 
                
                cfg.set_visible(cfg.open)
            end)

            if cfg.seperator then 
                library:create( "Frame" , {
                    AnchorPoint = vec2(0, 1);
                    Parent = self.items[ "elements" ];
                    Position = dim2(0, 0, 1, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 1, 0, 1);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(36, 36, 37)
                });
            end 

            flags[cfg.flag] = {} 
            config_flags[cfg.flag] = cfg.set
            
            cfg.refresh_options(cfg.options)
            cfg.set(cfg.default)
                
            return setmetatable(cfg, library)
        end

        function library:label(options)
            local cfg = {
                enabled = options.enabled or nil,
                name = options.name or "Toggle",
                seperator = options.seperator or options.Seperator or false;
                info = options.info or nil; 

                items = {};
            }

            local items = cfg.items; do 
                items[ "label" ] = library:create( "TextButton" , {
                    FontFace = fonts.small;
                    TextColor3 = rgb(0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = "";
                    Parent = self.items[ "elements" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Size = dim2(1, 0, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                items[ "name" ] = library:create( "TextLabel" , {
                    FontFace = fonts.small;
                    TextColor3 = rgb(245, 245, 245);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = cfg.name;
                    Parent = items[ "label" ];
                    Name = "\0";
                    Size = dim2(1, 0, 0, 0);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 16;
                    BackgroundColor3 = rgb(255, 255, 255)
                });

                if cfg.info then 
                    items[ "info" ] = library:create( "TextLabel" , {
                        FontFace = fonts.small;
                        TextColor3 = rgb(130, 130, 130);
                        BorderColor3 = rgb(0, 0, 0);
                        TextWrapped = true;
                        Text = cfg.info;
                        Parent = items[ "label" ];
                        Name = "\0";
                        Position = dim2(0, 5, 0, 17);
                        Size = dim2(1, -10, 0, 0);
                        BackgroundTransparency = 1;
                        TextXAlignment = Enum.TextXAlignment.Left;
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.XY;
                        TextSize = 16;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                end 
                
                library:create( "UIPadding" , {
                    Parent = items[ "name" ];
                    PaddingRight = dim(0, 5);
                    PaddingLeft = dim(0, 5)
                });
                
                items[ "right_components" ] = library:create( "Frame" , {
                    Parent = items[ "label" ];
                    Name = "\0";
                    Position = dim2(1, 0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 0, 1, 0);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                library:create( "UIListLayout" , {
                    FillDirection = Enum.FillDirection.Horizontal;
                    HorizontalAlignment = Enum.HorizontalAlignment.Right;
                    Parent = items[ "right_components" ];
                    Padding = dim(0, 9);
                    SortOrder = Enum.SortOrder.LayoutOrder
                });                
            end 

            if cfg.seperator then 
                library:create( "Frame" , {
                    AnchorPoint = vec2(0, 1);
                    Parent = self.items[ "elements" ];
                    Position = dim2(0, 0, 1, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 1, 0, 1);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(36, 36, 37)
                });
            end 

            return setmetatable(cfg, library)
        end 
        
        function library:colorpicker(options) 
            local cfg = {
                name = options.name or "Color", 
                flag = options.flag or library:next_flag(),

                color = options.color or color(1, 1, 1), -- Default to white color if not provided
                alpha = options.alpha and 1 - options.alpha or 0,
                
                open = false, 
                callback = options.callback or function() end,
                items = {};

                seperator = options.seperator or options.Seperator or false;
            }

            local dragging_sat = false 
            local dragging_hue = false 
            local dragging_alpha = false 

            local h, s, v = cfg.color:ToHSV() 
            local a = cfg.alpha 

            flags[cfg.flag] = {Color = cfg.color, Transparency = cfg.alpha}

            local label; 
            if not self.items.right_components then 
                label = self:label({name = cfg.name, seperator = cfg.seperator})
            end

            local items = cfg.items; do 
                -- Component
                    items[ "colorpicker" ] = library:create( "TextButton" , {
                        FontFace = fonts.small;
                        TextColor3 = rgb(0, 0, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "";
                        AutoButtonColor = false;
                        AnchorPoint = vec2(1, 0);
                        Parent = label and label.items.right_components or self.items[ "right_components" ];
                        Name = "\0";
                        Position = dim2(1, 0, 0, 0);
                        Size = dim2(0, 16, 0, 16);
                        BorderSizePixel = 0;
                        TextSize = 14;
                        BackgroundColor3 = rgb(54, 31, 184)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "colorpicker" ];
                        CornerRadius = dim(0, 4)
                    });
                    
                    items[ "colorpicker_inline" ] = library:create( "Frame" , {
                        Parent = items[ "colorpicker" ];
                        Size = dim2(1, -2, 1, -2);
                        Name = "\0";
                        BorderMode = Enum.BorderMode.Inset;
                        BorderColor3 = rgb(0, 0, 0);
                        Position = dim2(0, 1, 0, 1);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(54, 31, 184)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "colorpicker_inline" ];
                        CornerRadius = dim(0, 4)
                    });
                    
                    library:create( "UIGradient" , {
                        Color = rgbseq{rgbkey(0, rgb(211, 211, 211)), rgbkey(1, rgb(211, 211, 211))};
                        Parent = items[ "colorpicker_inline" ]
                    });         
                --
                
                -- Colorpicker
                    items[ "colorpicker_holder" ] = library:create( "Frame" , {
                        Parent = library[ "other" ];
                        Name = "\0";
                        Position = dim2(0.20000000298023224, 20, 0.296999990940094, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(0, 166, 0, 197);
                        BorderSizePixel = 0;
                        Visible = true;
                        BackgroundColor3 = rgb(25, 25, 29)
                    });

                    items[ "colorpicker_fade" ] = library:create( "Frame" , {
                        Parent = items[ "colorpicker_holder" ];
                        Name = "\0";
                        BackgroundTransparency = 0;
                        Position = dim2(0, 0, 0, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, 0, 1, 0);
                        BorderSizePixel = 0;
                        ZIndex = 100;
                        BackgroundColor3 = rgb(25, 25, 29)
                    });
                    
                    items[ "colorpicker_components" ] = library:create( "Frame" , {
                        Parent = items[ "colorpicker_holder" ];
                        Name = "\0";
                        Position = dim2(0, 1, 0, 1);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -2, 1, -2);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(22, 22, 24)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "colorpicker_components" ];
                        CornerRadius = dim(0, 6)
                    });
                    
                    items[ "saturation_holder" ] = library:create( "Frame" , {
                        Parent = items[ "colorpicker_components" ];
                        Name = "\0";
                        Position = dim2(0, 7, 0, 7);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -14, 1, -80);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 39, 39)
                    });
                    
                    items[ "sat" ] = library:create( "TextButton" , {
                        Parent = items[ "saturation_holder" ];
                        Name = "\0";
                        Size = dim2(1, 0, 1, 0);
                        Text = "";
                        AutoButtonColor = false;
                        BorderColor3 = rgb(0, 0, 0);
                        ZIndex = 2;
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "sat" ];
                        CornerRadius = dim(0, 4)
                    });
                    
                    library:create( "UIGradient" , {
                        Rotation = 270;
                        Transparency = numseq{numkey(0, 0), numkey(1, 1)};
                        Parent = items[ "sat" ];
                        Color = rgbseq{rgbkey(0, rgb(0, 0, 0)), rgbkey(1, rgb(0, 0, 0))}
                    });
                    
                    items[ "val" ] = library:create( "Frame" , {
                        Name = "\0";
                        Parent = items[ "saturation_holder" ];
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, 0, 1, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    library:create( "UIGradient" , {
                        Parent = items[ "val" ];
                        Transparency = numseq{numkey(0, 0), numkey(1, 1)}
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "val" ];
                        CornerRadius = dim(0, 4)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "saturation_holder" ];
                        CornerRadius = dim(0, 4)
                    });
                    
                    items[ "satvalpicker" ] = library:create( "TextButton" , {
                        BorderColor3 = rgb(0, 0, 0);
                        AutoButtonColor = false;
                        Text = "";
                        AnchorPoint = vec2(0, 1);
                        Parent = items[ "saturation_holder" ];
                        Name = "\0";
                        Position = dim2(0, 0, 4, 0);
                        Size = dim2(0, 8, 0, 8);
                        ZIndex = 5;
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 0, 0)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "satvalpicker" ];
                        CornerRadius = dim(0, 9999)
                    });
                    
                    library:create( "UIStroke" , {
                        Color = rgb(255, 255, 255);
                        Parent = items[ "satvalpicker" ];
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                    });
                    
                    items[ "hue_gradient" ] = library:create( "TextButton" , {
                        Parent = items[ "colorpicker_components" ];
                        Name = "\0";
                        Position = dim2(0, 10, 1, -64);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -20, 0, 8);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255);
                        AutoButtonColor = false;
                        Text = "";
                    });
                    
                    library:create( "UIGradient" , {
                        Color = rgbseq{rgbkey(0, rgb(255, 0, 0)), rgbkey(0.17, rgb(255, 255, 0)), rgbkey(0.33, rgb(0, 255, 0)), rgbkey(0.5, rgb(0, 255, 255)), rgbkey(0.67, rgb(0, 0, 255)), rgbkey(0.83, rgb(255, 0, 255)), rgbkey(1, rgb(255, 0, 0))};
                        Parent = items[ "hue_gradient" ]
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "hue_gradient" ];
                        CornerRadius = dim(0, 6)
                    });
                    
                    items[ "hue_picker" ] = library:create( "TextButton" , {
                        BorderColor3 = rgb(0, 0, 0);
                        AutoButtonColor = false;
                        Text = "";
                        AnchorPoint = vec2(0, 0.5);
                        Parent = items[ "hue_gradient" ];
                        Name = "\0";
                        Position = dim2(0, 0, 0.5, 0);
                        Size = dim2(0, 8, 0, 8);
                        ZIndex = 5;
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 0, 0)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "hue_picker" ];
                        CornerRadius = dim(0, 9999)
                    });
                    
                    library:create( "UIStroke" , {
                        Color = rgb(255, 255, 255);
                        Parent = items[ "hue_picker" ];
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                    });
                    
                    items[ "alpha_gradient" ] = library:create( "TextButton" , {
                        Parent = items[ "colorpicker_components" ];
                        Name = "\0";
                        Position = dim2(0, 10, 1, -46);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(1, -20, 0, 8);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(25, 25, 29);
                        AutoButtonColor = false;
                        Text = "";
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "alpha_gradient" ];
                        CornerRadius = dim(0, 6)
                    });
                    
                    items[ "alpha_picker" ] = library:create( "TextButton" , {
                        BorderColor3 = rgb(0, 0, 0);
                        AutoButtonColor = false;
                        Text = "";
                        AnchorPoint = vec2(0, 0.5);
                        Parent = items[ "alpha_gradient" ];
                        Name = "\0";
                        Position = dim2(1, 0, 0.5, 0);
                        Size = dim2(0, 8, 0, 8);
                        ZIndex = 5;
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 0, 0)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "alpha_picker" ];
                        CornerRadius = dim(0, 9999)
                    });
                    
                    library:create( "UIStroke" , {
                        Color = rgb(255, 255, 255);
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
                        Parent = items[ "alpha_picker" ]
                    });
                    
                    library:create( "UIGradient" , {
                        Color = rgbseq{rgbkey(0, rgb(0, 0, 0)), rgbkey(1, rgb(255, 255, 255))};
                        Parent = items[ "alpha_gradient" ]
                    });
                    
                    items[ "alpha_indicator" ] = library:create( "ImageLabel" , {
                        ScaleType = Enum.ScaleType.Tile;
                        BorderColor3 = rgb(0, 0, 0);
                        Parent = items[ "alpha_gradient" ];
                        Image = "rbxassetid://18274452449";
                        BackgroundTransparency = 1;
                        Name = "\0";
                        Size = dim2(1, 0, 1, 0);
                        TileSize = dim2(0, 6, 0, 6);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(0, 0, 0)
                    });
                    
                    library:create( "UIGradient" , {
                        Color = rgbseq{rgbkey(0, rgb(112, 112, 112)), rgbkey(1, rgb(255, 0, 0))};
                        Transparency = numseq{numkey(0, 0.8062499761581421), numkey(1, 0)};
                        Parent = items[ "alpha_indicator" ]
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "alpha_indicator" ];
                        CornerRadius = dim(0, 6)
                    });
                    
                    library:create( "UIGradient" , {
                        Rotation = 90;
                        Parent = items[ "colorpicker_components" ];
                        Color = rgbseq{rgbkey(0, rgb(255, 255, 255)), rgbkey(1, rgb(66, 66, 66))}
                    });

                    items[ "input" ] = library:create( "TextBox" , {
                        FontFace = fonts.font;
                        AnchorPoint = vec2(1, 1);
                        Text = "";
                        Parent = items[ "colorpicker_components" ];
                        Name = "\0";
                        TextTruncate = Enum.TextTruncate.AtEnd;
                        BorderSizePixel = 0;
                        PlaceholderColor3 = rgb(255, 255, 255);
                        CursorPosition = -1;
                        ClearTextOnFocus = false;
                        TextSize = 14;
                        BackgroundColor3 = rgb(255, 255, 255);
                        TextColor3 = rgb(72, 72, 72);
                        BorderColor3 = rgb(0, 0, 0);
                        Position = dim2(1, -8, 1, -11);
                        Size = dim2(1, -16, 0, 18);
                        BackgroundColor3 = rgb(33, 33, 35)
                    }); 
                    
                    library:create( "UICorner" , {
                        Parent = items[ "input" ];
                        CornerRadius = dim(0, 3)
                    });
                    
                    items[ "UICorenr" ] = library:create( "UICorner" , { -- fire misstypo (im not fixing this RAWR)
                        Parent = items[ "colorpicker_holder" ];
                        Name = "\0";
                        CornerRadius = dim(0, 4)
                    });
                --                  
            end;

            function cfg.set_visible(bool)
                items[ "colorpicker_fade" ].BackgroundTransparency = 0
                items[ "colorpicker_holder" ].Parent = bool and library[ "items" ] or library[ "other" ]
                items[ "colorpicker_holder" ].Position = dim_offset(items[ "colorpicker" ].AbsolutePosition.X, items[ "colorpicker" ].AbsolutePosition.Y + items[ "colorpicker" ].AbsoluteSize.Y + 45)

                library:tween(items[ "colorpicker_fade" ], {BackgroundTransparency = 1}, Enum.EasingStyle.Quad, 0.4)
                library:tween(items[ "colorpicker_holder" ], {Position = items[ "colorpicker_holder" ].Position + dim_offset(0, 20)}) -- p100 check
                
                if not (self.sanity and library.current_open == self and self.open) then 
                    library:close_element(cfg)
                end
            end

            function cfg.set(color, alpha)
                if type(color) == "boolean" then 
                    return
                end 

                if color then 
                    h, s, v = color:ToHSV()
                end
                
                if alpha then 
                    a = alpha
                end 
                
                local Color = hsv(h, s, v)

                -- Ok so quick story, should I cache any of this? no...?? anyways I know this code is very bad but its your fault for buying a ui with animations (on a serious note im too lazy to make this look nice)
                -- Also further note, yeah I kind of did this scale_factor * size-valuesize.plane because then I would have to do tomfoolery to make it clip properly.
                library:tween(items[ "hue_picker" ], {Position = dim2(0, (items[ "hue_gradient" ].AbsoluteSize.X - items[ "hue_picker" ].AbsoluteSize.X) * h, 0.5, 0)}, Enum.EasingStyle.Linear, 0.05)
                library:tween(items[ "alpha_picker" ], {Position = dim2(0, (items[ "alpha_gradient" ].AbsoluteSize.X - items[ "alpha_picker" ].AbsoluteSize.X) * (1 - a), 0.5, 0)}, Enum.EasingStyle.Linear, 0.05)
                library:tween(items[ "satvalpicker" ], {Position = dim2(0, s * (items[ "saturation_holder" ].AbsoluteSize.X - items[ "satvalpicker" ].AbsoluteSize.X), 1, 1 - v * (items[ "saturation_holder" ].AbsoluteSize.Y - items[ "satvalpicker" ].AbsoluteSize.Y))}, Enum.EasingStyle.Linear, 0.05)

                items[ "alpha_indicator" ]:FindFirstChildOfClass("UIGradient").Color = rgbseq{rgbkey(0, rgb(112, 112, 112)), rgbkey(1, hsv(h, 1, 1))}; -- shit code
                
                items[ "colorpicker" ].BackgroundColor3 = Color
                items[ "colorpicker_inline" ].BackgroundColor3 = Color
                items[ "saturation_holder" ].BackgroundColor3 = hsv(h, 1, 1)

                items[ "hue_picker" ].BackgroundColor3 = hsv(h, 1, 1)
                items[ "alpha_picker" ].BackgroundColor3 = hsv(h, 1, 1 - a)
                items[ "satvalpicker" ].BackgroundColor3 = hsv(h, s, v)

                flags[cfg.flag] = {
                    Color = Color;
                    Transparency = a 
                }
                
                local color = items[ "colorpicker" ].BackgroundColor3
                items[ "input" ].Text = string.format("%s, %s, %s, ", library:round(color.R * 255), library:round(color.G * 255), library:round(color.B * 255))
                items[ "input" ].Text ..= library:round(1 - a, 0.01)
                
                cfg.callback(Color, a)
            end
            
            function cfg.update_color() 
                local mouse = uis:GetMouseLocation() 
                local offset = vec2(mouse.X, mouse.Y - gui_offset) 

                if dragging_sat then	
                    s = math.clamp((offset - items["sat"].AbsolutePosition).X / items["sat"].AbsoluteSize.X, 0, 1)
                    v = 1 - math.clamp((offset - items["sat"].AbsolutePosition).Y / items["sat"].AbsoluteSize.Y, 0, 1)
                elseif dragging_hue then
                    h = math.clamp((offset - items[ "hue_gradient" ].AbsolutePosition).X / items[ "hue_gradient" ].AbsoluteSize.X, 0, 1)
                elseif dragging_alpha then
                    a = 1 - math.clamp((offset - items[ "alpha_gradient" ].AbsolutePosition).X / items[ "alpha_gradient" ].AbsoluteSize.X, 0, 1)
                end

                cfg.set()
            end

            items[ "colorpicker" ].MouseButton1Click:Connect(function()
                cfg.open = not cfg.open 

                cfg.set_visible(cfg.open)            
            end)

            uis.InputChanged:Connect(function(input)
                if (dragging_sat or dragging_hue or dragging_alpha) and input.UserInputType == Enum.UserInputType.MouseMovement then
                    cfg.update_color() 
                end
            end)

            library:connection(uis.InputEnded, function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    dragging_sat = false
                    dragging_hue = false
                    dragging_alpha = false
                end
            end)    

            items[ "alpha_gradient" ].MouseButton1Down:Connect(function()
                dragging_alpha = true 
            end)
            
            items[ "hue_gradient" ].MouseButton1Down:Connect(function()
                dragging_hue = true 
            end)
            
            items[ "sat" ].MouseButton1Down:Connect(function()
                dragging_sat = true  
            end)

            items[ "input" ].FocusLost:Connect(function()
                local text = items[ "input" ].Text
                local r, g, b, a = library:convert(text)
                
                if r and g and b and a then 
                    cfg.set(rgb(r, g, b), 1 - a)
                end 
            end)

            items[ "input" ].Focused:Connect(function()
                library:tween(items[ "input" ], {TextColor3 = rgb(245, 245, 245)})
            end)

            items[ "input" ].FocusLost:Connect(function()
                library:tween(items[ "input" ], {TextColor3 = rgb(72, 72, 72)})
            end)
            
            cfg.set(cfg.color, cfg.alpha)
            config_flags[cfg.flag] = cfg.set

            return setmetatable(cfg, library)
        end 

        function library:textbox(options) 
            local cfg = {
                name = options.name or "TextBox",
                placeholder = options.placeholder or options.placeholdertext or options.holder or options.holdertext or "type here...",
                default = options.default or "",
                flag = options.flag or library:next_flag(),
                callback = options.callback or function() end,
                visible = options.visible or true,
                items = {};
            }

            flags[cfg.flag] = cfg.default

            local items = cfg.items; do 
                items[ "textbox" ] = library:create( "TextButton" , {
                    LayoutOrder = -1;
                    FontFace = fonts.font;
                    TextColor3 = rgb(0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = "";
                    Parent = self.items[ "elements" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Size = dim2(1, 0, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                items[ "name" ] = library:create( "TextLabel" , {
                    FontFace = fonts.font;
                    TextColor3 = rgb(245, 245, 245);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = cfg.name;
                    Parent = items[ "textbox" ];
                    Name = "\0";
                    Size = dim2(1, 0, 0, 0);
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 16;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                library:create( "UIPadding" , {
                    Parent = items[ "name" ];
                    PaddingRight = dim(0, 5);
                    PaddingLeft = dim(0, 5)
                });
                
                items[ "right_components" ] = library:create( "Frame" , {
                    Parent = items[ "textbox" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Position = dim2(0, 4, 0, 19);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, 0, 0, 12);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                library:create( "UIListLayout" , {
                    Parent = items[ "right_components" ];
                    Padding = dim(0, 7);
                    SortOrder = Enum.SortOrder.LayoutOrder;
                    FillDirection = Enum.FillDirection.Horizontal
                });
                
                items[ "input" ] = library:create( "TextBox" , {
                    FontFace = fonts.font;
                    Text = "";
                    Parent = items[ "right_components" ];
                    Name = "\0";
                    TextTruncate = Enum.TextTruncate.AtEnd;
                    BorderSizePixel = 0;
                    PlaceholderColor3 = rgb(255, 255, 255);
                    CursorPosition = -1;
                    ClearTextOnFocus = false;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255);
                    TextColor3 = rgb(72, 72, 72);
                    BorderColor3 = rgb(0, 0, 0);
                    Position = dim2(1, 0, 0, 0);
                    Size = dim2(1, -4, 0, 30);
                    BackgroundColor3 = rgb(33, 33, 35)
                }); 

                library:create( "UICorner" , {
                    Parent = items[ "input" ];
                    CornerRadius = dim(0, 3)
                });                
                
                library:create( "UIPadding" , {
                    Parent = items[ "right_components" ];
                    PaddingTop = dim(0, 4);
                    PaddingRight = dim(0, 4)
                });
            end 
            
            function cfg.set(text) 
                flags[cfg.flag] = text

                items[ "input" ].Text = text

                cfg.callback(text)
            end 
            
            items[ "input" ]:GetPropertyChangedSignal("Text"):Connect(function()
                cfg.set(items[ "input" ].Text) 
            end)

            items[ "input" ].Focused:Connect(function()
                library:tween(items[ "input" ], {TextColor3 = rgb(245, 245, 245)})
            end)

            items[ "input" ].FocusLost:Connect(function()
                library:tween(items[ "input" ], {TextColor3 = rgb(72, 72, 72)})
            end)
                
            if cfg.default then 
                cfg.set(cfg.default) 
            end

            config_flags[cfg.flag] = cfg.set

            return setmetatable(cfg, library)
        end

        function library:keybind(options) 
            local cfg = {
                flag = options.flag or library:next_flag(),
                callback = options.callback or function() end,
                name = options.name or nil, 
                ignore_key = options.ignore or false, 

                key = options.key or nil, 
                mode = options.mode or "Toggle",
                active = options.default or false, 

                open = false,
                binding = nil, 

                hold_instances = {},
                items = {};
            }

            flags[cfg.flag] = {
                mode = cfg.mode,
                key = cfg.key, 
                active = cfg.active
            }

            local items = cfg.items; do 
                -- Component
                    items[ "keybind_element" ] = library:create( "TextButton" , {
                        FontFace = fonts.font;
                        TextColor3 = rgb(0, 0, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "";
                        Parent = self.items[ "elements" ];
                        Name = "\0";
                        BackgroundTransparency = 1;
                        Size = dim2(1, 0, 0, 0);
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.Y;
                        TextSize = 14;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    items[ "name" ] = library:create( "TextLabel" , {
                        FontFace = fonts.font;
                        TextColor3 = rgb(245, 245, 245);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = cfg.name;
                        Parent = items[ "keybind_element" ];
                        Name = "\0";
                        Size = dim2(1, 0, 0, 0);
                        BackgroundTransparency = 1;
                        TextXAlignment = Enum.TextXAlignment.Left;
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.XY;
                        TextSize = 16;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    library:create( "UIPadding" , {
                        Parent = items[ "name" ];
                        PaddingRight = dim(0, 5);
                        PaddingLeft = dim(0, 5)
                    });
                    
                    items[ "right_components" ] = library:create( "Frame" , {
                        Parent = items[ "keybind_element" ];
                        Name = "\0";
                        Position = dim2(1, 0, 0, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        Size = dim2(0, 0, 1, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    library:create( "UIListLayout" , {
                        FillDirection = Enum.FillDirection.Horizontal;
                        HorizontalAlignment = Enum.HorizontalAlignment.Right;
                        Parent = items[ "right_components" ];
                        Padding = dim(0, 7);
                        SortOrder = Enum.SortOrder.LayoutOrder
                    });
                    
                    items[ "keybind_holder" ] = library:create( "TextButton" , {
                        FontFace = fonts.font;
                        TextColor3 = rgb(0, 0, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "";
                        Parent = items[ "right_components" ];
                        AutoButtonColor = false;
                        AnchorPoint = vec2(1, 0);
                        Size = dim2(0, 0, 0, 16);
                        Name = "\0";
                        Position = dim2(1, 0, 0, 0);
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.X;
                        TextSize = 14;
                        BackgroundColor3 = rgb(33, 33, 35)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "keybind_holder" ];
                        CornerRadius = dim(0, 4)
                    });
                    
                    items[ "key" ] = library:create( "TextLabel" , {
                        FontFace = fonts.font;
                        TextColor3 = rgb(86, 86, 87);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "LSHIFT";
                        Parent = items[ "keybind_holder" ];
                        Name = "\0";
                        Size = dim2(1, -12, 0, 0);
                        BackgroundTransparency = 1;
                        TextXAlignment = Enum.TextXAlignment.Left;
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.XY;
                        TextSize = 14;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    library:create( "UIPadding" , {
                        Parent = items[ "key" ];
                        PaddingTop = dim(0, 1);
                        PaddingRight = dim(0, 5);
                        PaddingLeft = dim(0, 5)
                    });                                  
                -- 
                
                -- Mode Holder
                    items[ "dropdown" ] = library:create( "Frame" , {
                        BorderColor3 = rgb(0, 0, 0);
                        Parent = library.items;
                        Name = "\0";
                        BackgroundTransparency = 1;
                        Position = dim2(0, 0, 0, 0);
                        Size = dim2(0, 0, 0, 0);
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.X;
                        BackgroundColor3 = rgb(0, 0, 0)
                    });
                    
                    items[ "inline" ] = library:create( "Frame" , {
                        Parent = items[ "dropdown" ];
                        Size = dim2(1, 0, 1, 0);
                        Name = "\0";
                        ClipsDescendants = true;
                        BorderColor3 = rgb(0, 0, 0);
                        BorderSizePixel = 0;
                        BackgroundColor3 = rgb(22, 22, 24)
                    });
                    
                    library:create( "UIPadding" , {
                        PaddingBottom = dim(0, 6);
                        PaddingTop = dim(0, 3);
                        PaddingLeft = dim(0, 3);
                        Parent = items[ "inline" ]
                    });
                    
                    library:create( "UIListLayout" , {
                        Parent = items[ "inline" ];
                        Padding = dim(0, 5);
                        SortOrder = Enum.SortOrder.LayoutOrder
                    });
                    
                    library:create( "UICorner" , {
                        Parent = items[ "inline" ];
                        CornerRadius = dim(0, 4)
                    });
                    
                    local options = {"Hold", "Toggle", "Always"}
                    
                    cfg.y_size = 20
                    for _, option in options do                        
                        local name = library:create( "TextButton" , {
                            FontFace = fonts.font;
                            TextColor3 = rgb(72, 72, 73);
                            BorderColor3 = rgb(0, 0, 0);
                            Text = option;
                            Parent = items[ "inline" ];
                            Name = "\0";
                            Size = dim2(0, 0, 0, 0);
                            BackgroundTransparency = 1;
                            TextXAlignment = Enum.TextXAlignment.Left;
                            BorderSizePixel = 0;
                            AutomaticSize = Enum.AutomaticSize.XY;
                            TextSize = 14;
                            BackgroundColor3 = rgb(255, 255, 255)
                        }); cfg.hold_instances[option] = name
                        library:apply_theme(name, "accent", "TextColor3")
                        
                        cfg.y_size += name.AbsoluteSize.Y

                        library:create( "UIPadding" , {
                            Parent = name;
                            PaddingTop = dim(0, 1);
                            PaddingRight = dim(0, 5);
                            PaddingLeft = dim(0, 5)
                        });

                        name.MouseButton1Click:Connect(function()
                            cfg.set(option)

                            cfg.set_visible(false)

                            cfg.open = false
                        end)
                    end
                -- 
            end 
            
            function cfg.modify_mode_color(path) -- ts so frikin tuff 💀
                for _, v in cfg.hold_instances do 
                    v.TextColor3 = rgb(72, 72, 72)
                end 

                cfg.hold_instances[path].TextColor3 = themes.preset.accent
            end

            function cfg.set_mode(mode) 
                cfg.mode = mode 

                if mode == "Always" then
                    cfg.set(true)
                elseif mode == "Hold" then
                    cfg.set(false)
                end

                flags[cfg.flag]["mode"] = mode
                cfg.modify_mode_color(mode)
            end 

            function cfg.set(input)
                if type(input) == "boolean" then 
                    cfg.active = input

                    if cfg.mode == "Always" then 
                        cfg.active = true
                    end
                elseif tostring(input):find("Enum") then 
                    input = input.Name == "Escape" and "NONE" or input
                    
                    cfg.key = input or "NONE"	
                elseif find({"Toggle", "Hold", "Always"}, input) then 
                    if input == "Always" then 
                        cfg.active = true 
                    end 

                    cfg.mode = input
                    cfg.set_mode(cfg.mode) 
                elseif type(input) == "table" then 
                    input.key = type(input.key) == "string" and input.key ~= "NONE" and library:convert_enum(input.key) or input.key
                    input.key = input.key == Enum.KeyCode.Escape and "NONE" or input.key

                    cfg.key = input.key or "NONE"
                    cfg.mode = input.mode or "Toggle"

                    if input.active then
                        cfg.active = input.active
                    end

                    cfg.set_mode(cfg.mode) 
                end 

                cfg.callback(cfg.active)

                local text = tostring(cfg.key) ~= "Enums" and (keys[cfg.key] or tostring(cfg.key):gsub("Enum.", "")) or nil
                local __text = text and (tostring(text):gsub("KeyCode.", ""):gsub("UserInputType.", ""))
                
                items[ "key" ].Text = __text

                flags[cfg.flag] = {
                    mode = cfg.mode,
                    key = cfg.key, 
                    active = cfg.active
                }
            end

            function cfg.set_visible(bool)
                local size = bool and cfg.y_size or 0
                library:tween(items[ "dropdown" ], {Size = dim_offset(items[ "keybind_holder" ].AbsoluteSize.X, size)})

                items[ "dropdown" ].Position = dim_offset(items[ "keybind_holder" ].AbsolutePosition.X, items[ "keybind_holder" ].AbsolutePosition.Y + items[ "keybind_holder" ].AbsoluteSize.Y + 60)
            end
        
            items[ "keybind_holder" ].MouseButton1Down:Connect(function()
                task.wait()
                items[ "key" ].Text = "..."	

                cfg.binding = library:connection(uis.InputBegan, function(keycode, game_event)  
                    cfg.set(keycode.KeyCode ~= Enum.KeyCode.Unknown and keycode.KeyCode or keycode.UserInputType)
                    
                    cfg.binding:Disconnect() 
                    cfg.binding = nil
                end)
            end)

            items[ "keybind_holder" ].MouseButton2Down:Connect(function()
                cfg.open = not cfg.open 

                cfg.set_visible(cfg.open)
            end)

            library:connection(uis.InputBegan, function(input, game_event) 
                if not game_event then
                    local selected_key = input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode or input.UserInputType

                    if selected_key == cfg.key then 
                        if cfg.mode == "Toggle" then 
                            cfg.active = not cfg.active
                            cfg.set(cfg.active)
                        elseif cfg.mode == "Hold" then 
                            cfg.set(true)
                        end
                    end
                end
            end)    

            library:connection(uis.InputEnded, function(input, game_event) 
                if game_event then 
                    return 
                end 

                local selected_key = input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode or input.UserInputType
    
                if selected_key == cfg.key then
                    if cfg.mode == "Hold" then 
                        cfg.set(false)
                    end
                end
            end)
            
            cfg.set({mode = cfg.mode, active = cfg.active, key = cfg.key})           
            config_flags[cfg.flag] = cfg.set

            return setmetatable(cfg, library)
        end

        function library:button(options) 
            local cfg = {
                name = options.name or "TextBox",
                callback = options.callback or function() end,
                items = {};
            }
            
            local items = cfg.items; do 
                items[ "button_element" ] = library:create( "Frame" , {
                    Parent = self.items[ "elements" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Size = dim2(1, 0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                items[ "button" ] = library:create( "TextButton" , {
                    FontFace = fonts.font;
                    TextColor3 = rgb(0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = "";
                    AutoButtonColor = false;
                    AnchorPoint = vec2(1, 0);
                    Parent = items[ "button_element" ];
                    Name = "\0";
                    Position = dim2(1, -4, 0, 0);
                    Size = dim2(1, -8, 0, 30);
                    BorderSizePixel = 0;
                    TextSize = 14;
                    BackgroundColor3 = rgb(33, 33, 35)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "button" ];
                    CornerRadius = dim(0, 3)
                });
                
                items[ "name" ] = library:create( "TextLabel" , {
                    FontFace = fonts.small;
                    TextColor3 = rgb(245, 245, 245);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = cfg.name;
                    Parent = items[ "button" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Size = dim2(1, 0, 1, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255)
                }); library:apply_theme(items[ "name" ], "accent", "BackgroundColor3");                            
            end 

            items[ "button" ].MouseButton1Click:Connect(function()
                cfg.callback()

                items[ "name" ].TextColor3 = themes.preset.accent 
                library:tween(items[ "name" ], {TextColor3 = rgb(245, 245, 245)})
            end)
            
            return setmetatable(cfg, library)
        end 

        function library:settings(options)  
            local cfg = {
                open = false; 
                items = {}; 
                sanity = true; -- made this for my own sanity.
            }

            local items = cfg.items; do 
                items[ "outline" ] = library:create( "Frame" , {
                    Name = "\0";
                    Visible = true;
                    Parent = library[ "items" ];
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 0, 0, 0);
                    ClipsDescendants = true;
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    BackgroundColor3 = rgb(25, 25, 29)
                });
                
                items[ "inline" ] = library:create( "Frame" , {
                    Parent = items[ "outline" ];
                    Name = "\0";
                    Position = dim2(0, 1, 0, 1);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(1, -2, 1, -2);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(22, 22, 24)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "inline" ];
                    CornerRadius = dim(0, 7)
                });
                
                items[ "elements" ] = library:create( "Frame" , {
                    BorderColor3 = rgb(0, 0, 0);
                    Parent = items[ "inline" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Position = dim2(0, 10, 0, 10);
                    Size = dim2(1, -20, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.Y;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                library:create( "UIListLayout" , {
                    Parent = items[ "elements" ];
                    Padding = dim(0, 10);
                    SortOrder = Enum.SortOrder.LayoutOrder
                });
                
                library:create( "UIPadding" , {
                    PaddingBottom = dim(0, 15);
                    Parent = items[ "elements" ]
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "outline" ];
                    CornerRadius = dim(0, 7)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "fade" ];
                    CornerRadius = dim(0, 7)
                });
                
                items[ "tick" ] = library:create( "ImageButton" , {
                    Image = "rbxassetid://128797200442698";
                    Name = "\0";
                    AutoButtonColor = false;
                    Parent = self.items[ "right_components" ];
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 16, 0, 16);
                    BorderSizePixel = 0;
                    BackgroundColor3 = rgb(255, 255, 255)
                });                
            end 

            function cfg.set_visible(bool)                 
                library:tween(items[ "outline" ], {Size = dim_offset(bool and 240 or 0, 0)})
                items[ "outline" ].Position = dim_offset(items[ "tick" ].AbsolutePosition.X, items[ "tick" ].AbsolutePosition.Y + 90)
                library:close_element(cfg)
            end
            
            items[ "tick" ].MouseButton1Click:Connect(function()
                cfg.open = not cfg.open

                cfg.set_visible(cfg.open)
            end)

            return setmetatable(cfg, library)
        end 

        function library:list(properties) 
            local cfg = {
                items = {};
                options = properties.options or {"1", "2", "3"};
                flag = properties.flag or library:next_flag();    
                callback = properties.callback or function() end;
                data_store = {};        
                current_element;
            }

            local items = cfg.items; do
                items[ "list" ] = library:create( "Frame" , {
                    Parent = self.items[ "elements" ];
                    BackgroundTransparency = 1;
                    Name = "\0";
                    Size = dim2(1, 0, 0, 0);
                    BorderColor3 = rgb(0, 0, 0);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                library:create( "UIListLayout" , {
                    Parent = items[ "list" ];
                    Padding = dim(0, 10);
                    SortOrder = Enum.SortOrder.LayoutOrder
                });
                
                library:create( "UIPadding" , {
                    Parent = items[ "list" ];
                    PaddingRight = dim(0, 4);
                    PaddingLeft = dim(0, 4)
                });
            end 

            function cfg.refresh_options(options_to_refresh) -- ignore goofy parameter
                for _,option in cfg.data_store do 
                    option:Destroy()
                end

                for _, option_data in options_to_refresh do -- haha u skids no next >_<
                    local button = library:create( "TextButton" , {
                        FontFace = fonts.small;
                        TextColor3 = rgb(0, 0, 0);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = "";
                        AutoButtonColor = false;
                        AnchorPoint = vec2(1, 0);
                        Parent = items[ "list" ];
                        Name = "\0";
                        Position = dim2(1, 0, 0, 0);
                        Size = dim2(1, 0, 0, 30);
                        BorderSizePixel = 0;
                        TextSize = 14;
                        BackgroundColor3 = rgb(33, 33, 35)
                    }); cfg.data_store[#cfg.data_store + 1] = button;

                    local name = library:create( "TextLabel" , {
                        FontFace = fonts.font;
                        TextColor3 = rgb(72, 72, 73);
                        BorderColor3 = rgb(0, 0, 0);
                        Text = option_data;
                        Parent = button;
                        Name = "\0";
                        BackgroundTransparency = 1;
                        Size = dim2(1, 0, 1, 0);
                        BorderSizePixel = 0;
                        AutomaticSize = Enum.AutomaticSize.XY;
                        TextSize = 14;
                        BackgroundColor3 = rgb(255, 255, 255)
                    });
                    
                    library:create( "UICorner" , {
                        Parent = button;
                        CornerRadius = dim(0, 3)
                    });     

                    button.MouseButton1Click:Connect(function()
                        local current = cfg.current_element 
                        if current and current ~= name then 
                            library:tween(current, {TextColor3 = rgb(72, 72, 72)})
                        end

                        flags[cfg.flag] = option_data
                        cfg.callback(option_data)
                        library:tween(name, {TextColor3 = rgb(245, 245, 245)})
                        cfg.current_element = name
                    end)

                    name.MouseEnter:Connect(function()
                        if cfg.current_element == name then 
                            return 
                        end 

                        library:tween(name, {TextColor3 = rgb(140, 140, 140)})
                    end)

                    name.MouseLeave:Connect(function()
                        if cfg.current_element == name then 
                            return 
                        end 

                        library:tween(name, {TextColor3 = rgb(72, 72, 72)})
                    end)
                end
            end

            cfg.refresh_options(cfg.options)

            return setmetatable(cfg, library)
        end 

        function library:init_config(window) 
            window:seperator({name = "Settings"})
            local main = window:tab({name = "Configs", tabs = {"Main"}})
            
            local column = main:column({})
            local section = column:section({name = "Configs", size = 1, default = true, icon = "rbxassetid://139628202576511"})
            config_holder = section:list({options = {"Report", "This", "Error", "To", "Finobe"}, callback = function(option) end, flag = "config_name_list"}); library:update_config_list()
            
            local column = main:column({})
            local section = column:section({name = "Settings", side = "right", size = 1, default = true, icon = "rbxassetid://129380150574313"})
            section:textbox({name = "Config name:", flag = "config_name_text"})
            section:button({name = "Save", callback = function() writefile(library.directory .. "/configs/" .. flags["config_name_text"] or flags["config_name_list"] .. ".cfg", library:get_config()) library:update_config_list() notifications:create_notification({name = "Configs", info = "Saved config to:\n" .. flags["config_name_list"] or flags["config_name_text"]}) end}) 
            section:button({name = "Load", callback = function() library:load_config(readfile(library.directory .. "/configs/" .. flags["config_name_list"] .. ".cfg"))  library:update_config_list() notifications:create_notification({name = "Configs", info = "Loaded config:\n" .. flags["config_name_list"]}) end})
            section:button({name = "Delete", callback = function() delfile(library.directory .. "/configs/" .. flags["config_name_list"] .. ".cfg")  library:update_config_list() notifications:create_notification({name = "Configs", info = "Deleted config:\n" .. flags["config_name_list"]}) end})
            section:colorpicker({name = "Menu Accent", callback = function(color, alpha) library:update_theme("accent", color) end, color = themes.preset.accent})
            section:keybind({name = "Menu Bind", key = Enum.KeyCode.T, callback = function(bool) window.toggle_menu(bool) end, default = true})
        end
    --

    -- Notification Library
        function notifications:refresh_notifs() 
            local offset = 50

            for i, v in notifications.notifs do
                local Position = vec2(20, offset)
                library:tween(v, {Position = dim_offset(Position.X, Position.Y)}, Enum.EasingStyle.Quad, 0.4)
                offset += (v.AbsoluteSize.Y + 10)
            end

            return offset
        end
        
        function notifications:fade(path, is_fading)
            local fading = is_fading and 1 or 0 
            
            library:tween(path, {BackgroundTransparency = fading}, Enum.EasingStyle.Quad, 1)

            for _, instance in path:GetDescendants() do 
                if not instance:IsA("GuiObject") then 
                    if instance:IsA("UIStroke") then
                        library:tween(instance, {Transparency = fading}, Enum.EasingStyle.Quad, 1)
                    end
        
                    continue
                end 
        
                if instance:IsA("TextLabel") then
                    library:tween(instance, {TextTransparency = fading})
                elseif instance:IsA("Frame") then
                    library:tween(instance, {BackgroundTransparency = instance.Transparency and 0.6 and is_fading and 1 or 0.6}, Enum.EasingStyle.Quad, 1)
                end
            end
        end 
        
        function notifications:create_notification(options)
            local cfg = {
                name = options.name or "This is a title!";
                info = options.info or "This is extra info!";
                lifetime = options.lifetime or 3;
                items = {};
                outline;
            }

            local items = cfg.items; do 
                items[ "notification" ] = library:create( "Frame" , {
                    Parent = library[ "items" ];
                    Size = dim2(0, 210, 0, 53);
                    Name = "\0";
                    BorderColor3 = rgb(0, 0, 0);
                    BorderSizePixel = 0;
                    BackgroundTransparency = 1;
                    AnchorPoint = vec2(1, 0);
                    AutomaticSize = Enum.AutomaticSize.Y;
                    BackgroundColor3 = rgb(14, 14, 16)
                });
                
                library:create( "UIStroke" , {
                    Color = rgb(23, 23, 29);
                    Parent = items[ "notification" ];
                    Transparency = 1;
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                });
                
                items[ "title" ] = library:create( "TextLabel" , {
                    FontFace = fonts.font;
                    TextColor3 = rgb(255, 255, 255);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = cfg.name;
                    Parent = items[ "notification" ];
                    Name = "\0";
                    BackgroundTransparency = 1;
                    Position = dim2(0, 7, 0, 6);
                    BorderSizePixel = 0;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "notification" ];
                    CornerRadius = dim(0, 3)
                });
                
                items[ "info" ] = library:create( "TextLabel" , {
                    FontFace = fonts.font;
                    TextColor3 = rgb(145, 145, 145);
                    BorderColor3 = rgb(0, 0, 0);
                    Text = cfg.info;
                    Parent = items[ "notification" ];
                    Name = "\0";
                    Position = dim2(0, 9, 0, 22);
                    BorderSizePixel = 0;
                    BackgroundTransparency = 1;
                    TextXAlignment = Enum.TextXAlignment.Left;
                    TextWrapped = true;
                    AutomaticSize = Enum.AutomaticSize.XY;
                    TextSize = 14;
                    BackgroundColor3 = rgb(255, 255, 255)
                });
                
                library:create( "UIPadding" , {
                    PaddingBottom = dim(0, 17);
                    PaddingRight = dim(0, 8);
                    Parent = items[ "info" ]
                });
                
                items[ "bar" ] = library:create( "Frame" , {
                    AnchorPoint = vec2(0, 1);
                    Parent = items[ "notification" ];
                    Name = "\0";
                    Position = dim2(0, 8, 1, -6);
                    BorderColor3 = rgb(0, 0, 0);
                    Size = dim2(0, 0, 0, 5);
                    BackgroundTransparency = 1;
                    BorderSizePixel = 0;
                    BackgroundColor3 = themes.preset.accent
                });
                
                library:create( "UICorner" , {
                    Parent = items[ "bar" ];
                    CornerRadius = dim(0, 999)
                });
                
                library:create( "UIPadding" , {
                    PaddingRight = dim(0, 8);
                    Parent = items[ "notification" ]
                });
            end
            
            local index = #notifications.notifs + 1
            notifications.notifs[index] = items[ "notification" ]

            notifications:fade(items[ "notification" ], false)
            
            local offset = notifications:refresh_notifs()

            items[ "notification" ].Position = dim_offset(20, offset)

            library:tween(items[ "notification" ], {AnchorPoint = vec2(0, 0)}, Enum.EasingStyle.Quad, 1)
            library:tween(items[ "bar" ], {Size = dim2(1, -8, 0, 5)}, Enum.EasingStyle.Quad, cfg.lifetime)

            task.spawn(function()
                task.wait(cfg.lifetime)
                
                notifications.notifs[index] = nil
                
                notifications:fade(items[ "notification" ], true)
                
                library:tween(items[ "notification" ], {AnchorPoint = vec2(1, 0)}, Enum.EasingStyle.Quad, 1)

                task.wait(1)
        
                items[ "notification" ]:Destroy() 
            end)
        end
    --
-- 

return library
end)()

local WHITE       = Color3.fromRGB(255, 255, 255)
local DARK_PURPLE = Color3.fromRGB(80, 15, 120)
local NEBULA_PURPLE = Color3.fromRGB(177, 156, 255) -- Light purple from title

local function notify(title, text)
    pcall(function() library.notifications:create_notification({ name = tostring(title), info = tostring(text), lifetime = 3 }) end)
end
    pcall(function()
        if library.Notify then
            library:Notify({ Title = title, Text = text, Duration = 3 })
        end
    end)

local HitParts = {
    "head","neck","uppertorso","lowertorso","leftupperarm","leftlowerarm","lefthand",
    "rightupperarm","rightlowerarm","righthand","leftupperleg","leftlowerleg","leftfoot",
    "rightupperleg","rightlowerleg","rightfoot","humanoidrootpart","closest part",
}
local HITPART_MAP = {
    ["head"]="Head",["neck"]="Neck",["uppertorso"]="UpperTorso",["lowertorso"]="LowerTorso",
    ["leftupperarm"]="LeftUpperArm",["leftlowerarm"]="LeftLowerArm",["lefthand"]="LeftHand",
    ["rightupperarm"]="RightUpperArm",["rightlowerarm"]="RightLowerArm",["righthand"]="RightHand",
    ["leftupperleg"]="LeftUpperLeg",["leftlowerleg"]="LeftLowerLeg",["leftfoot"]="LeftFoot",
    ["rightupperleg"]="RightUpperLeg",["rightlowerleg"]="RightLowerLeg",["rightfoot"]="RightFoot",
    ["humanoidrootpart"]="HumanoidRootPart",["closest part"]="Closest Part",
}
local CLOSEST_PART_NAMES = {"Head","Neck","UpperTorso","LowerTorso","HumanoidRootPart","LeftUpperArm","RightUpperArm","LeftLowerArm","RightLowerArm","LeftHand","RightHand","LeftUpperLeg","RightUpperLeg","LeftLowerLeg","RightLowerLeg","LeftFoot","RightFoot"}
local function ResolveClosestPart(character, requestedPart)
    if not character then return nil end
    if requestedPart ~= "Closest Part" then return character:FindFirstChild(requestedPart) or character:FindFirstChild("HumanoidRootPart") end
    local camPos = Camera.CFrame.Position
    local best, bestDist = nil, math.huge
    for _, name in ipairs(CLOSEST_PART_NAMES) do
        local part = character:FindFirstChild(name)
        if part then local d = (part.Position - camPos).Magnitude; if d < bestDist then bestDist = d; best = part end end
    end
    return best or character:FindFirstChild("HumanoidRootPart")
end
local function ResolveMultiAimPart(character, parts)
    if not character then return nil end
    if type(parts) == "string" then parts = { parts } end
    if not parts or #parts == 0 then return character:FindFirstChild("HumanoidRootPart") end
    local use_closest = false
    for _, p in ipairs(parts) do if p == "Closest Part" then use_closest = true; break end end
    if use_closest then
        local camPos = Camera.CFrame.Position
        local best, bestDist = nil, math.huge
        for _, name in ipairs(CLOSEST_PART_NAMES) do
            local part = character:FindFirstChild(name)
            if part then local d = (part.Position - camPos).Magnitude; if d < bestDist then bestDist = d; best = part end end
        end
        if best then return best end
    end
    for _, name in ipairs(parts) do
        if name ~= "Closest Part" then
            local part = character:FindFirstChild(name)
            if part then return part end
        end
    end
    return character:FindFirstChild("HumanoidRootPart")
end
local dot_gradient_ref = nil
-- ===== WHITELIST / BLACKLIST =====
local WL = { whitelist = {}, blacklist = {} }

local function wlPlayerNames()
    local t = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP then table.insert(t, p.Name) end
    end
    return t
end

local function namesFrom(v)
    local set = {}
    if type(v) == "table" then
        for k, val in pairs(v) do
            if val == true then set[k] = true
            elseif type(k) == "number" and type(val) == "string" then set[val] = true end
        end
    elseif type(v) == "string" then
        set[v] = true
    end
    return set
end

-- whitelisted players are always skipped; while the blacklist has entries, anyone not on it is skipped
local function isPlayerSkipped(p)
    if not p or p == LP then return true end
    if WL.whitelist[p.Name] then return true end
    if next(WL.blacklist) ~= nil and not WL.blacklist[p.Name] then return true end
    return false
end
_G.NEBULA_SKIP = isPlayerSkipped

--aimlock
local Aimlock = (function()
    local M = {
        enabled = false, initialized = false, onStateChange = nil, onLockChange = nil,
        lockKey = Enum.KeyCode.Insert, method = "Namecall",
        state = { locked_target = nil, locked_userid = nil, isTargetting = false, predicted_position = Vector3.new(1,1,1), forced_target = nil, auto_relock = false, missing_char_since = 0, lost_since = 0 },
        camlock = true, camSmooth = true, camSmoothValue = 1,
        autoAir = true, autoAirDelay = 0.2,
    }
    local lastAutoAir = 0
    local Settings = {
        HPrediction = 0.134, VPrediction = 0.134,
        AimParts = { "Head" }, MaxDistance = 500, LookConeDot = 0.90, UseChecks = true,
        Checks = { Knocked = false, Wall = false, Forcefield = false, Knife = false },
        AntiGroundShots = true, AntiGroundMult = 0.2,
        ShowTargetDot = true, TargetDotColor = WHITE, TargetDotColor2 = WHITE,
        TargetDotSize = 12, TargetDotOffset = 1.2,
    }
    local game_support = {
        [2788229376]={Remote="MainEvent",Argument="UpdateMousePosI"},[12238627497]={Remote="MainEvent",Argument="UpdateMousePos"},
        [5602055394]={Remote="MAINEVENT",Argument="MousePos"},[17403265390]={Remote="MAINEVENT",Argument="MOUSE"},
        [17403166075]={Remote="MAINEVENT",Argument="MOUSE"},[18111448661]={Remote="MAINEVENT",Argument="MOUSE"},
        [15186202290]={Remote="MAINEVENT",Argument="MOUSE"},[11143225577]={Remote="MAINEVENT",Argument="UpdateMousePos"},
        [15763494605]={Remote="MAINEVENT",Argument="MOUSE"},[15166543806]={Remote="MAINEVENT",Argument="MoonUpdateMousePos"},
        [17897702920]={Remote="MainEvent",Argument="UpdateMousePos"},[16033173781]={Remote="MainEvent",Argument="UpdateMousePos1"},
        [7213786345]={Remote="MainEvent",Argument="UpdateMousePosI"},[9825515356]={Remote="MainEvent",Argument="MousePosUpdate"},
        [16859411452]={Remote="MainEvent",Argument="UpdateMousePos"},[14277620939]={Remote="MainEvent",Argument="UpdateMousePos"},
    }
    local remote, mouse_argument
    do
        local cfg = game_support[game.PlaceId]
        if cfg then remote = ReplicatedStorage:FindFirstChild(cfg.Remote); mouse_argument = cfg.Argument
        else for _, name in ipairs({"MainEvent","MAINEVENT","Main","Remote"}) do local r = ReplicatedStorage:FindFirstChild(name); if r and r:IsA("RemoteEvent") then remote = r; mouse_argument = "MOUSE"; break end end end
    end
    local function has_char(p) return p and p.Character and p.Character:FindFirstChild("Humanoid") ~= nil end
    local function is_knocked(plr)
        if not (plr and plr.Character) then return false end
        local char = plr.Character
        if char:GetAttribute("Knocked") then return true end
        local bodyFx = char:FindFirstChild("BodyEffects")
        if bodyFx then local ko = bodyFx:FindFirstChild("K.O"); if ko and ko.Value then return true end end
        return false
    end
    local function is_forcefield(plr)
        if not has_char(plr) then return false end
        return plr.Character:FindFirstChildOfClass("ForceField") ~= nil
    end
    local function local_has_knife()
        if not LP.Character then return false end
        local tool = LP.Character:FindFirstChildWhichIsA("Tool")
        if not tool then return false end
        local n = tool.Name:lower()
        return n:find("katana") or n:find("knife") or n:find("sword") or n:find("bat") or n:find("fist") or n:find("crowbar")
    end
    local function is_visible(targetChar, targetPart)
        if not targetChar or not targetPart then return false end
        local origin = Camera.CFrame.Position; local dir = targetPart.Position - origin
        if dir.Magnitude < 0.1 then return true end
        local params = RaycastParams.new()
        local ok = pcall(function() params.FilterType = Enum.RaycastFilterType.Exclude end)
        if not ok then pcall(function() params.FilterType = Enum.RaycastFilterType.Blacklist end) end
        local exclude = { Camera, targetChar }
        if LP.Character then table.insert(exclude, LP.Character); for _, d in ipairs(LP.Character:GetDescendants()) do table.insert(exclude, d) end end
        for _, d in ipairs(targetChar:GetDescendants()) do table.insert(exclude, d) end
        params.FilterDescendantsInstances = exclude; params.IgnoreWater = true
        local result = Workspace:Raycast(origin, dir, params)
        if not result then return true end
        return result.Instance and result.Instance:IsDescendantOf(targetChar) or false
    end
    local function is_in_air(p)
        if not has_char(p) then return false end
        local root = p.Character:FindFirstChild("HumanoidRootPart")
        return root and math.abs(root.AssemblyLinearVelocity.Y) > 1 or false
    end
    local function resolve_aim_part(character, parts) return ResolveMultiAimPart(character, parts) end
    local function get_target_in_look_direction()
        if Settings.Checks.Knife and local_has_knife() then return nil end
        if not has_char(LP) then return nil end
        local myRoot = LP.Character:FindFirstChild("HumanoidRootPart"); if not myRoot then return nil end
        local camCF, lookDir = Camera.CFrame, Camera.CFrame.LookVector
        local best, bestDot = nil, Settings.LookConeDot
        for _, p in ipairs(Players:GetPlayers()) do
            if p == LP then continue end
            if not has_char(p) then continue end
            local head = resolve_aim_part(p.Character, Settings.AimParts); if not head then continue end
            if (head.Position - myRoot.Position).Magnitude > Settings.MaxDistance then continue end
            if Settings.UseChecks then
                if Settings.Checks.Knocked and is_knocked(p) then continue end
                if Settings.Checks.Forcefield and is_forcefield(p) then continue end
            end
            if Settings.Checks.Wall and not is_visible(p.Character, head) then continue end
            local dir = head.Position - camCF.Position
            if dir.Magnitude < 0.01 then continue end
            local dot = lookDir:Dot(dir.Unit)
            if dot > bestDot then bestDot = dot; best = p end
        end
        return best
    end
    local function get_predicted_position()
        local target = M.state.locked_target
        if not has_char(target) then return Vector3.new(0, 0, 0) end
        local aimPart = resolve_aim_part(target.Character, Settings.AimParts)
        if not aimPart then return Vector3.new(0, 0, 0) end
        local pos, vel = aimPart.Position, aimPart.AssemblyLinearVelocity
        if Settings.AntiGroundShots and is_in_air(target) then vel = Vector3.new(vel.X, math.abs(vel.Y * Settings.AntiGroundMult), vel.Z) end
        return Vector3.new(pos.X + vel.X * Settings.HPrediction, pos.Y + vel.Y * Settings.VPrediction, pos.Z)
    end
    local dot_frame
    local function ensure_dot()
        if dot_frame and dot_frame.Parent then return end
        local gui = LP:FindFirstChild("PlayerGui"); if not gui then return end
        local sg = gui:FindFirstChild("DaLockGui")
        if not sg then
            sg = Instance.new("ScreenGui"); sg.Name = "DaLockGui"; sg.ResetOnSpawn = false
            sg.IgnoreGuiInset = true; sg.DisplayOrder = 999; sg.Parent = gui
        end
        dot_frame = Instance.new("Frame")
        dot_frame.AnchorPoint = Vector2.new(0.5, 0.5)
        dot_frame.Size = UDim2.new(0, Settings.TargetDotSize, 0, Settings.TargetDotSize)
        dot_frame.BackgroundColor3 = WHITE; dot_frame.BorderSizePixel = 0
        dot_frame.Visible = false; dot_frame.ZIndex = 50; dot_frame.Parent = sg
        Instance.new("UICorner", dot_frame).CornerRadius = UDim.new(1, 0)
        local gradient = Instance.new("UIGradient")
        gradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0.00, Settings.TargetDotColor2), ColorSequenceKeypoint.new(0.50, Settings.TargetDotColor), ColorSequenceKeypoint.new(1.00, Settings.TargetDotColor) })
        gradient.Rotation = 45; gradient.Parent = dot_frame; dot_gradient_ref = gradient
    end
    local function do_lock()
        if not M.enabled then return end
        local target = M.state.forced_target or get_target_in_look_direction()
        if target then
            M.state.locked_target = target; M.state.locked_userid = target.UserId
            M.state.isTargetting = true; M.state.missing_char_since = 0; M.state.lost_since = 0
            if M.onLockChange then pcall(M.onLockChange, true, target) end
        else
            M.state.locked_target = nil; M.state.locked_userid = nil; M.state.isTargetting = false
            if M.onLockChange then pcall(M.onLockChange, false, nil) end
        end
    end
    local function do_unlock()
        local had = M.state.locked_target ~= nil
        M.state.locked_target = nil; M.state.locked_userid = nil; M.state.isTargetting = false
        M.state.missing_char_since = 0; M.state.lost_since = 0
        if dot_frame then dot_frame.Visible = false end
        if had and M.onLockChange then pcall(M.onLockChange, false, nil) end
    end
    function M.toggleLock() if not M.enabled then return end; if M.state.locked_target then do_unlock() else do_lock() end end
    local hook_installed = { namecall = false, index = false, raycast = false }
    local function install_hook()
        if not hook_installed.namecall then
            hook_installed.namecall = true
            local old
            old = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
                if M.method == "Namecall" and not checkcaller() and getnamecallmethod() == "FireServer" then
                    local args = { ... }
                    if typeof(args[1]) == "string" and typeof(args[2]) == "Vector3" then
                        if M.enabled and M.state.isTargetting and M.state.locked_target then args[2] = M.state.predicted_position end
                    end
                    return old(self, table.unpack(args))
                end
                return old(self, ...)
            end))
        end
        if not hook_installed.index then
            hook_installed.index = true
            local old
            old = hookmetamethod(game, "__index", newcclosure(function(self, key)
                if M.method == "Index" and not checkcaller() and M.enabled and M.state.isTargetting and M.state.locked_target then
                    local isMouse = false
                    pcall(function() if typeof(self) == "Instance" and self:IsA("Mouse") then isMouse = true end end)
                    if isMouse then
                        if key == "Hit" then return CFrame.new(M.state.predicted_position)
                        elseif key == "Target" then local char = M.state.locked_target.Character; if char then local part = resolve_aim_part(char, Settings.AimParts); if part then return part end end
                        elseif key == "UnitRay" then local origin = Camera.CFrame.Position; local dir = (M.state.predicted_position - origin).Unit; return Ray.new(origin, dir)
                        elseif key == "X" then return Camera:WorldToViewportPoint(M.state.predicted_position).X
                        elseif key == "Y" then return Camera:WorldToViewportPoint(M.state.predicted_position).Y
                        end
                    end
                end
                return old(self, key)
            end))
        end
        if not hook_installed.raycast then
            hook_installed.raycast = true
            local old
            old = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
                local nm = getnamecallmethod()
                if M.method == "Raycast" and not checkcaller() and M.enabled and M.state.isTargetting and M.state.locked_target then
                    if nm == "Raycast" or nm == "FindPartOnRay" or nm == "FindPartOnRayWithWhitelist" or nm == "FindPartOnRayWithIgnoreList" or nm == "FindPartOnRayWithIgnoreList2" then
                        local args = { ... }
                        local origin = Camera.CFrame.Position
                        local dir = (M.state.predicted_position - origin).Unit * 2000
                        if nm == "Raycast" then args[1] = origin; args[2] = dir
                        else args[1] = Ray.new(origin, dir) end
                        return old(self, table.unpack(args))
                    end
                end
                return old(self, ...)
            end))
        end
    end
    local function hook_gun(character)
        if not character then return end
        character.ChildAdded:Connect(function(tool)
            if not tool:IsA("Tool") then return end
            tool.Activated:Connect(function()
                if M.enabled and M.state.isTargetting and M.state.locked_target and remote and mouse_argument then
                    pcall(function() remote:FireServer(mouse_argument, M.state.predicted_position) end)
                end
            end)
        end)
    end
    local function init()
        if M.initialized then return end
        M.initialized = true; ensure_dot(); install_hook()
        if LP.Character then hook_gun(LP.Character) end
        LP.CharacterAdded:Connect(hook_gun)
        UIS.InputBegan:Connect(function(input, gpe)
            if gpe then return end
            if input.UserInputState ~= Enum.UserInputState.Begin then return end
            if input.KeyCode == M.lockKey then M.toggleLock() end
        end)
        RunService.RenderStepped:Connect(function()
            if not M.enabled then if dot_frame then dot_frame.Visible = false end; return end
            if Settings.Checks.Knife and local_has_knife() then
                if M.state.locked_target then do_unlock() end
                if dot_frame then dot_frame.Visible = false end
                return
            end
            if M.state.locked_target then
                local target = M.state.locked_target
                local stillInGame = target and target.Parent ~= nil
                local hasCharacter = has_char(target)
                if M.state.auto_relock then
                    if not stillInGame then
                        local reacquired = M.state.locked_userid and Players:GetPlayerByUserId(M.state.locked_userid)
                        if reacquired then
                            M.state.locked_target = reacquired; M.state.lost_since = 0; M.state.missing_char_since = 0
                            target = reacquired; hasCharacter = has_char(reacquired)
                        else
                            if M.state.lost_since == 0 then M.state.lost_since = tick() end
                            if tick() - M.state.lost_since > 120 then do_unlock() end
                            M.state.isTargetting = false
                            if dot_frame then dot_frame.Visible = false end
                            return
                        end
                    else M.state.lost_since = 0 end
                    if not hasCharacter then
                        if M.state.missing_char_since == 0 then M.state.missing_char_since = tick() end
                        if tick() - M.state.missing_char_since > 5 then do_unlock() end
                        M.state.isTargetting = false
                        if dot_frame then dot_frame.Visible = false end
                        return
                    else M.state.missing_char_since = 0 end
                else
                    if not stillInGame then do_unlock(); return end
                    if not hasCharacter then do_unlock(); return end
                end
            end
            if not M.state.locked_target then if dot_frame then dot_frame.Visible = false end; return end
            M.state.isTargetting = true; M.state.predicted_position = get_predicted_position()
            if M.camlock then
                local goal = CFrame.new(Camera.CFrame.Position, M.state.predicted_position)
                if M.camSmooth then Camera.CFrame = Camera.CFrame:Lerp(goal, M.camSmoothValue) else Camera.CFrame = goal end
            end
        end)
        pcall(function()
            RunService:BindToRenderStep("NebulaAimlockDot", Enum.RenderPriority.Camera.Value + 1, function()
                if not M.enabled or not dot_frame then if dot_frame then dot_frame.Visible = false end; return end
                if not M.state.locked_target or not has_char(M.state.locked_target) then dot_frame.Visible = false; return end
                if Settings.ShowTargetDot then
                    local head = resolve_aim_part(M.state.locked_target.Character, Settings.AimParts)
                    if head then
                        local above = head.Position + Vector3.new(0, Settings.TargetDotOffset, 0)
                        local sp, on = Camera:WorldToViewportPoint(above)
                        if on and sp.Z > 0 then dot_frame.Visible = true; dot_frame.Position = UDim2.new(0, sp.X, 0, sp.Y)
                        else dot_frame.Visible = false end
                    else dot_frame.Visible = false end
                end
            end)
        end)
        RunService.Heartbeat:Connect(function()
            if not M.enabled or not M.autoAir then return end
            local t = M.state.locked_target
            if not has_char(t) then return end
            local hum = t.Character:FindFirstChildOfClass("Humanoid"); if not hum then return end
            local ok, st = pcall(function() return hum:GetState() end)
            local airborne = ok and (st == Enum.HumanoidStateType.Jumping or st == Enum.HumanoidStateType.Freefall or hum.FloorMaterial == Enum.Material.Air)
            if not airborne then return end
            if tick() - lastAutoAir < M.autoAirDelay then return end
            lastAutoAir = tick()
            local char = LP.Character; if not char then return end
            local tool = char:FindFirstChildOfClass("Tool")
            if tool then pcall(function() tool:Activate() end) end
        end)
    end
    function M.setEnabled(state)
        M.enabled = state and true or false
        if M.enabled then init(); do_lock() else do_unlock() end
        if M.onStateChange then pcall(M.onStateChange, M.enabled) end
    end
    function M.setHPrediction(v) Settings.HPrediction = tonumber(v) or Settings.HPrediction end
    function M.setVPrediction(v) Settings.VPrediction = tonumber(v) or Settings.VPrediction end
    function M.setAimPart(part)
        if type(part) == "table" then Settings.AimParts = part
        elseif type(part) == "string" then Settings.AimParts = { part }
        else Settings.AimParts = { "Head" } end
        if #Settings.AimParts == 0 then Settings.AimParts = { "Head" } end
    end
    function M.setWallCheck(v) Settings.Checks.Wall = v and true or false end
    function M.setForcefieldCheck(v) Settings.Checks.Forcefield = v and true or false end
    function M.setKnifeCheck(v) Settings.Checks.Knife = v and true or false end
    function M.setCamlock(v) M.camlock = v and true or false end
    function M.setCamSmooth(v) M.camSmooth = v and true or false end
    function M.setCamSmoothValue(v) M.camSmoothValue = math.clamp(tonumber(v) or M.camSmoothValue, 0.01, 1) end
    function M.setAutoAir(v) M.autoAir = v and true or false end
    function M.setAutoAirDelay(v) M.autoAirDelay = tonumber(v) or M.autoAirDelay end
    function M.setAutoRelock(v) M.state.auto_relock = v and true or false end
    function M.setMethod(name)
        if name == "Namecall" or name == "Index" or name == "Raycast" then
            M.method = name
            if M.initialized then install_hook() end
        end
    end
    function M.setForcedTarget(plr)
        if not plr then M.state.forced_target = nil return end
        M.state.forced_target = plr
        if not M.enabled then M.setEnabled(true) else do_lock() end
    end
    function M.clearForcedTarget()
        M.state.forced_target = nil
        if M.enabled then do_lock()
        else M.state.locked_target = nil; M.state.isTargetting = false; if dot_frame then dot_frame.Visible = false end end
    end
    M.Settings = Settings
    return M
end)()

--silent aim
local SilentAimPrediction = (function()
    local M = { enabled=false, hookInstalled=false,
        state = { target=nil, isTargetting=false, predicted_position=Vector3.new(1,1,1) } }

    -- PC only check
    local IS_MOBILE = UIS.TouchEnabled and not UIS.KeyboardEnabled
    if IS_MOBILE then
        function M.setEnabled() end
        function M.setAimPart() end
        function M.setFOV() end
        function M.setFOVTransparency() end
        function M.setHPrediction() end
        function M.setVPrediction() end
        function M.setWallCheck() end
        function M.setKnockedCheck() end
        function M.setForcefieldCheck() end
        function M.setKnifeCheck() end
        function M.setFOVVisible() end
        function M.setFOVInnerColor() end
        function M.setFOVOuterColor() end
        return M
    end

    local FOV_RADIUS_MULT, H_PREDICTION, V_PREDICTION = 1.5, 0.134, 0.134
    local FOV_BASE, FOV_TRANSPARENCY = 80, 0.5
    local AIM_PARTS = { "Head" }
    local CHECK_WALL, CHECK_KNOCKED, CHECK_FORCEFIELD, CHECK_KNIFE = false, false, false, false
    local FOV_VISIBLE, FOV_INNER_COLOR, FOV_OUTER_COLOR = true, WHITE, WHITE
    local SCAN_INTERVAL = 1/25
    local nextScan = 0
    
    local game_support = {
        [2788229376]={Remote="MainEvent",Argument="UpdateMousePosI"},[12238627497]={Remote="MainEvent",Argument="UpdateMousePos"},
        [5602055394]={Remote="MAINEVENT",Argument="MousePos"},[17403265390]={Remote="MAINEVENT",Argument="MOUSE"},
        [17403166075]={Remote="MAINEVENT",Argument="MOUSE"},[18111448661]={Remote="MAINEVENT",Argument="MOUSE"},
        [15186202290]={Remote="MAINEVENT",Argument="MOUSE"},[11143225577]={Remote="MAINEVENT",Argument="UpdateMousePos"},
        [15763494605]={Remote="MAINEVENT",Argument="MOUSE"},[15166543806]={Remote="MAINEVENT",Argument="MoonUpdateMousePos"},
        [17897702920]={Remote="MainEvent",Argument="UpdateMousePos"},[16033173781]={Remote="MainEvent",Argument="UpdateMousePos1"},
        [7213786345]={Remote="MainEvent",Argument="UpdateMousePosI"},[9825515356]={Remote="MainEvent",Argument="MousePosUpdate"},
        [16859411452]={Remote="MainEvent",Argument="UpdateMousePos"},[14277620939]={Remote="MainEvent",Argument="UpdateMousePos"},
    }
    local game_config = game_support[game.PlaceId]
    local remote, mouse_argument
    if game_config then remote = ReplicatedStorage:FindFirstChild(game_config.Remote); mouse_argument = game_config.Argument
    else for _, name in ipairs({"MainEvent","MAINEVENT","Main","Remote"}) do local r = ReplicatedStorage:FindFirstChild(name); if r and r:IsA("RemoteEvent") then remote = r; mouse_argument = "MOUSE"; break end end end
    
    local drawings
    local function ensureDrawings()
        if drawings then return end
        local DrawingLib = rawget(_G, "Drawing") or Drawing
        if not DrawingLib then
            local ok, lib = pcall(function() return loadstring(game:HttpGet("https://raw.githubusercontent.com/linemaster2/storage/main/Drawing.lua"))() end)
            if ok and lib then DrawingLib = lib end
        end
        if not DrawingLib then return end
        local function mkC(filled, color, radius)
            local c = DrawingLib.new("Circle"); c.Visible, c.Filled, c.Color, c.NumSides = false, filled, color, 64
            c.Radius = radius or 1; return c
        end
        drawings = { fov_outside=mkC(false,DARK_PURPLE), fov_inside=mkC(true,DARK_PURPLE),
            tracer=DrawingLib.new("Line"), center_dot=mkC(true,DARK_PURPLE,4),
            pm_outline=mkC(false,WHITE,5), pm_fill=mkC(true,DARK_PURPLE,5) }
        drawings.tracer.Visible = false
    end
    
    local function get_fov_center() local pos = UIS:GetMouseLocation(); return Vector2.new(pos.X, pos.Y) end
    local function has_char(p) return p and p.Character and p.Character:FindFirstChild("Humanoid") ~= nil end
    local function w2s(pos) local p, on = camera:WorldToViewportPoint(pos); return Vector2.new(p.X, p.Y), on and p.Z > 0 end
    
    local function is_knocked(plr)
        if not (plr and plr.Character) then return false end
        local char = plr.Character
        if char:GetAttribute("Knocked") then return true end
        local bodyFx = char:FindFirstChild("BodyEffects")
        if bodyFx then local ko = bodyFx:FindFirstChild("K.O"); if ko and ko.Value then return true end end
        return false
    end
    
    local function is_forcefield(plr)
        if not has_char(plr) then return false end
        return plr.Character:FindFirstChildOfClass("ForceField") ~= nil
    end
    
    local function local_has_knife()
        if not player.Character then return false end
        local tool = player.Character:FindFirstChildWhichIsA("Tool")
        if not tool then return false end
        local n = tool.Name:lower()
        return n:find("katana") or n:find("knife") or n:find("sword") or n:find("bat") or n:find("fist") or n:find("crowbar")
    end
    
    local function is_visible(targetChar, targetPart)
        if not targetChar or not targetPart then return false end
        local origin = camera.CFrame.Position
        local dir = targetPart.Position - origin
        if dir.Magnitude < 0.1 then return true end
        local params = RaycastParams.new()
        local ok = pcall(function() params.FilterType = Enum.RaycastFilterType.Exclude end)
        if not ok then pcall(function() params.FilterType = Enum.RaycastFilterType.Blacklist end) end
        local exclude = { camera, targetChar }
        if player.Character then table.insert(exclude, player.Character); for _, d in ipairs(player.Character:GetDescendants()) do table.insert(exclude, d) end end
        for _, d in ipairs(targetChar:GetDescendants()) do table.insert(exclude, d) end
        params.FilterDescendantsInstances = exclude
        params.IgnoreWater = true
        local result = workspace:Raycast(origin, dir, params)
        if not result then return true end
        return result.Instance and result.Instance:IsDescendantOf(targetChar) or false
    end
    
    local function get_closest_player()
        if CHECK_KNIFE and local_has_knife() then return nil end
        local center = get_fov_center(); local radius = FOV_BASE * FOV_RADIUS_MULT; local closest
        for _, p in ipairs(Players:GetPlayers()) do
            if p == player then continue end
                        if _G.NEBULA_SKIP and _G.NEBULA_SKIP(p) then continue end
            local char = p.Character
            if not char then continue end
            local part = ResolveMultiAimPart(char, AIM_PARTS) or char:FindFirstChild("HumanoidRootPart")
            if not part then continue end
            local sp, on = w2s(part.Position); if not on then continue end
            if CHECK_KNOCKED and is_knocked(p) then continue end
            if CHECK_FORCEFIELD and is_forcefield(p) then continue end
            if CHECK_WALL and not is_visible(char, part) then continue end
            local dx, dy = center.X - sp.X, center.Y - sp.Y
            local d = math.sqrt(dx*dx + dy*dy)
            if d <= radius then radius = d; closest = p end
        end
        return closest
    end
    
    local function get_predicted_position()
        local target = M.state.target
        if not target then return Vector3.new(0, 0, 0) end
        local char = target.Character
        if not char then return Vector3.new(0, 0, 0) end
        local aim_part = ResolveMultiAimPart(char, AIM_PARTS) or char:FindFirstChild("HumanoidRootPart")
        if not aim_part then return Vector3.new(0, 0, 0) end
        local pos, vel = aim_part.Position, aim_part.AssemblyLinearVelocity
        return Vector3.new(pos.X + vel.X*H_PREDICTION, pos.Y + vel.Y*V_PREDICTION, pos.Z + vel.Z*H_PREDICTION)
    end
    
    local function install_hook()
        if M.hookInstalled then return end; M.hookInstalled = true
        
        local mainEvent = game:GetService("ReplicatedStorage"):FindFirstChild("MAINEVENT")
        local lokiRemotes = game:GetService("ReplicatedStorage"):FindFirstChild("LokiRemotes")
        local lokiRequest = lokiRemotes and lokiRemotes:FindFirstChild("Request")
        local aimEvent = game:GetService("ReplicatedStorage"):FindFirstChild("AimEvent")
        
        local oldNamecall
        oldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
            local method = getnamecallmethod()
            if not checkcaller() and method == "FireServer" then
                if M.enabled and M.state.isTargetting and M.state.target and M.state.predicted_position then
                    local args = { ... }
                    if self == mainEvent then
                        if args[1] == "MOUSE" and typeof(args[2]) == "Vector3" then
                            args[2] = M.state.predicted_position
                            return oldNamecall(self, table.unpack(args))
                        end
                    elseif self == lokiRequest then
                        if args[1] == "Cast" and typeof(args[3]) == "Vector3" then
                            args[3] = M.state.predicted_position
                            return oldNamecall(self, table.unpack(args))
                        end
                    elseif self == aimEvent then
                        if type(args[1]) == "table" and typeof(args[1][1]) == "Vector3" then
                            args[1] = { M.state.predicted_position }
                            return oldNamecall(self, table.unpack(args))
                        end
                    end
                end
            end
            return oldNamecall(self, ...)
        end))
    end
    
    RunService.RenderStepped:Connect(function()
        if not M.enabled or not drawings then
            if drawings then for _, d in pairs(drawings) do d.Visible = false end end
            M.state.target, M.state.isTargetting = nil, false
            return
        end
        local now = tick()
        if now >= nextScan then
            nextScan = now + SCAN_INTERVAL
            local nt = get_closest_player()
            M.state.target = nt
            M.state.isTargetting = nt ~= nil
        end
        if M.state.target then
            local c = M.state.target.Character
            if not c or not c:FindFirstChild("HumanoidRootPart") then M.state.target = nil; M.state.isTargetting = false end
        end
        if M.state.isTargetting then M.state.predicted_position = get_predicted_position() end
        local center = get_fov_center(); local radius = FOV_BASE * FOV_RADIUS_MULT
        drawings.fov_outside.Visible = FOV_VISIBLE
        drawings.fov_outside.Radius = radius
        drawings.fov_outside.Color = FOV_OUTER_COLOR
        drawings.fov_outside.Position = center
        drawings.fov_inside.Visible = FOV_VISIBLE
        drawings.fov_inside.Radius = radius
        drawings.fov_inside.Color = FOV_INNER_COLOR
        drawings.fov_inside.Transparency = FOV_TRANSPARENCY
        drawings.fov_inside.Position = center
        drawings.center_dot.Visible = true
        drawings.center_dot.Position = center
        drawings.center_dot.Color = FOV_INNER_COLOR
        if M.state.isTargetting then
            local ps, on = w2s(M.state.predicted_position)
            drawings.tracer.Visible = on
            if on then
                drawings.tracer.From = center; drawings.tracer.To = ps
                drawings.tracer.Color = FOV_INNER_COLOR; drawings.tracer.Thickness = 2; drawings.tracer.Transparency = 0.5
                drawings.pm_outline.Position = ps; drawings.pm_fill.Position = ps
            end
            drawings.pm_outline.Visible = on; drawings.pm_outline.Color = FOV_OUTER_COLOR
            drawings.pm_fill.Visible = on; drawings.pm_fill.Color = FOV_INNER_COLOR
            drawings.pm_fill.Transparency = 0.2
        else
            drawings.tracer.Visible = false
            drawings.pm_outline.Visible = false
            drawings.pm_fill.Visible = false
        end
    end)
    
    local function hook_gun(character)
        if not character then return end
        character.ChildAdded:Connect(function(tool)
            if tool:IsA("Tool") then
                tool.Activated:Connect(function()
                    if M.enabled and M.state.isTargetting and M.state.target and remote and mouse_argument then
                        pcall(function() remote:FireServer(mouse_argument, M.state.predicted_position) end)
                    end
                end)
            end
        end)
    end
    if player.Character then hook_gun(player.Character) end
    player.CharacterAdded:Connect(hook_gun)
    
    function M.setEnabled(state)
        M.enabled = state and true or false
        if M.enabled then ensureDrawings(); install_hook()
        else
            M.state.target, M.state.isTargetting = nil, false
            if drawings then for _, d in pairs(drawings) do d.Visible = false end end
        end
    end
    
    function M.setAimPart(parts)
        if type(parts) == "string" then AIM_PARTS = { parts }
        elseif type(parts) == "table" then AIM_PARTS = parts
        else AIM_PARTS = { "Head" } end
        if #AIM_PARTS == 0 then AIM_PARTS = { "Head" } end
    end
    function M.setFOV(size) FOV_BASE = math.clamp(tonumber(size) or 80, 1, 100) end
    function M.setFOVTransparency(p) FOV_TRANSPARENCY = math.clamp((tonumber(p) or 50)/100, 0, 1) end
    function M.setHPrediction(v) H_PREDICTION = tonumber(v) or H_PREDICTION end
    function M.setVPrediction(v) V_PREDICTION = tonumber(v) or V_PREDICTION end
    function M.setWallCheck(v) CHECK_WALL = v and true or false end
    function M.setKnockedCheck(v) CHECK_KNOCKED = v and true or false end
    function M.setForcefieldCheck(v) CHECK_FORCEFIELD = v and true or false end
    function M.setKnifeCheck(v) CHECK_KNIFE = v and true or false end
    function M.setFOVVisible(v) FOV_VISIBLE = v and true or false end
    function M.setFOVInnerColor(c) FOV_INNER_COLOR = c end
    function M.setFOVOuterColor(c) FOV_OUTER_COLOR = c end
    
    return M
end)()

--auto fire
local AutoFire = (function()
    local M = { enabled=false, initialized=false }
    local SHOTS_PER_SECOND = 10
    local IGNORE_MELEE = true
    local CheckKnock, CheckKnife, CheckForcefield, CheckWall = false, false, false, false
    local activeTool, lastFireTime, loopConn = nil, 0, nil
    local function is_melee_or_consumable(tool)
        if not IGNORE_MELEE then return false end
        local n = tool.Name:lower()
        return n:find("katana") or n:find("knife") or n:find("sword") or n:find("bat")
            or n:find("fist") or n:find("crowbar") or n:find("pizza") or n:find("donut") or n:find("cola")
    end
    local function is_gun(tool)
        if not tool or not tool:IsA("Tool") then return false end
        if not tool:FindFirstChild("Handle") then return false end
        if is_melee_or_consumable(tool) then return false end
        return true
    end
    local function activateTool(tool)
        if not tool or not tool.Parent then return end
        if tool.Parent ~= player.Character then return end
        pcall(function() tool:Activate() end)
    end
    local function onEquip(tool)
        if not M.enabled then return end
        if not is_gun(tool) then return end
        activeTool = tool
        lastFireTime = tick() + 0.1
        task.wait(0.05)
        if M.enabled and activeTool == tool and tool.Parent == player.Character then
            lastFireTime = tick()
            activateTool(tool)
        end
    end
    local function hookCharacter(character)
        if not character then return end
        character.ChildAdded:Connect(function(child) if child:IsA("Tool") then onEquip(child) end end)
        character.ChildRemoved:Connect(function(child) if child:IsA("Tool") and child == activeTool then activeTool = nil end end)
    end
    local function has_char(p) return p and p.Character and p.Character:FindFirstChild("Humanoid") end
    local function is_knocked(plr)
        if not (plr and plr.Character) then return false end
        local char = plr.Character
        if char:GetAttribute("Knocked") then return true end
        local bodyFx = char:FindFirstChild("BodyEffects")
        if bodyFx then local ko = bodyFx:FindFirstChild("K.O"); if ko and ko.Value then return true end end
        return false
    end
    local function has_forcefield(plr)
        if not (plr and plr.Character) then return false end
        return plr.Character:FindFirstChildOfClass("ForceField") ~= nil
    end
    local function local_has_katana()
        if not player.Character then return false end
        local tool = player.Character:FindFirstChildWhichIsA("Tool")
        if not tool then return false end
        local n = tool.Name:lower()
        return n:find("katana") or n:find("knife") or n:find("sword") or n:find("bat") or n:find("fist")
    end
    local function get_aimed_player()
        local origin, dir
        if UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then origin = camera.CFrame.Position; dir = camera.CFrame.LookVector
        else local mousePos = UserInputService:GetMouseLocation(); local inset = GuiService:GetGuiInset(); local ray = camera:ViewportPointToRay(mousePos.X - inset.X, mousePos.Y - inset.Y); origin = ray.Origin; dir = ray.Direction end
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        local filter = {}
        if player.Character then table.insert(filter, player.Character) end
        params.FilterDescendantsInstances = filter
        params.IgnoreWater = true
        local hit = workspace:Raycast(origin, dir.Unit * 1000, params)
        if hit and hit.Instance then
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= player and has_char(p) and hit.Instance:IsDescendantOf(p.Character) then return p end
            end
        end
        return nil
    end
    local function is_visible(targetPlayer)
        if not targetPlayer or not targetPlayer.Character then return false end
        local targetChar = targetPlayer.Character
        local head = targetChar:FindFirstChild("Head") or targetChar:FindFirstChild("HumanoidRootPart")
        if not head then return false end
        local origin = camera.CFrame.Position
        local dir = head.Position - origin
        if dir.Magnitude < 0.1 then return true end
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        local exclude = { camera, targetChar }
        if player.Character then table.insert(exclude, player.Character); for _, d in ipairs(player.Character:GetDescendants()) do table.insert(exclude, d) end end
        for _, d in ipairs(targetChar:GetDescendants()) do table.insert(exclude, d) end
        params.FilterDescendantsInstances = exclude
        params.IgnoreWater = true
        local result = workspace:Raycast(origin, dir, params)
        if not result then return true end
        return result.Instance and result.Instance:IsDescendantOf(targetChar) or false
    end
    local function should_fire()
        if CheckKnife and local_has_katana() then return false end
        if CheckKnock or CheckForcefield or CheckWall then
            local target = get_aimed_player()
            if not target then return false end
            if CheckKnock and is_knocked(target) then return false end
            if CheckForcefield and has_forcefield(target) then return false end
            if CheckWall and not is_visible(target) then return false end
        end
        return true
    end
    local function startLoop()
        if loopConn then return end
        loopConn = RunService.Heartbeat:Connect(function()
            if not M.enabled then return end
            if not activeTool or activeTool.Parent ~= player.Character then return end
            local interval = 1 / SHOTS_PER_SECOND
            local now = tick()
            if now - lastFireTime < interval then return end
            local ok, shouldFire = pcall(should_fire)
            if not ok then lastFireTime = now; return end
            if not shouldFire then return end
            lastFireTime = now
            activateTool(activeTool)
        end)
    end
    local function init()
        if M.initialized then return end
        M.initialized = true
        if player.Character then
            hookCharacter(player.Character)
            local already = player.Character:FindFirstChildWhichIsA("Tool")
            if already then onEquip(already) end
        end
        player.CharacterAdded:Connect(function(char) activeTool = nil; task.wait(0.2); hookCharacter(char) end)
        startLoop()
    end
    function M.setEnabled(state)
        M.enabled = state and true or false
        if M.enabled then
            init()
            if player.Character then
                local tool = player.Character:FindFirstChildWhichIsA("Tool")
                if tool and is_gun(tool) then onEquip(tool) end
            end
        else activeTool = nil end
    end
    function M.setSpeed(v) SHOTS_PER_SECOND = math.clamp(tonumber(v) or 10, 0.1, 100) end
    function M.setFireDelay(v) local d = tonumber(v); if d and d > 0 then SHOTS_PER_SECOND = 1 / d end end
    function M.setKnockCheck(v) CheckKnock = v and true or false end
    function M.setKnifeCheck(v) CheckKnife = v and true or false end
    function M.setForcefieldCheck(v) CheckForcefield = v and true or false end
    function M.setWallCheck(v) CheckWall = v and true or false end
    return M
end)()

--rapid fire
local RapidFire = (function()
    local M = { enabled=false, initialized=false }
    local FIRE_RATE, mouseDown = 0.015, false
    local function getTool() local char = LP.Character; if not char then return nil end; return char:FindFirstChildOfClass("Tool") end
    local function activateTool() local tool = getTool(); if tool then pcall(function() tool:Activate() end) end end
    local function init()
        if M.initialized then return end; M.initialized = true
        UIS.InputBegan:Connect(function(input, gp) if gp then return end; if input.UserInputType == Enum.UserInputType.MouseButton1 then mouseDown = true end end)
        UIS.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 then mouseDown = false end end)
        task.spawn(function() while true do if M.enabled and mouseDown then activateTool(); task.wait(FIRE_RATE) else task.wait(0.1) end end end)
    end
    function M.setEnabled(state) M.enabled = state and true or false; if M.enabled then init() end end
    function M.setFireRate(v) FIRE_RATE = math.clamp(tonumber(v) or 0.015, 0.005, 1) end
    return M
end)()

--triggerbot
local TriggerBot = (function()
    local M = { enabled=false, initialized=false, hookInstalled=false, method="Namecall",
        state = { target=nil, predicted_position=Vector3.new(0,0,0), isTargetting=false } }
    local SETTINGS = { AimRadius=20, FireDelay=0.08, HPrediction=0.155, VPrediction=0.155,
        SilentAim=true, HitParts={ "Head" }, CheckWall=false, CheckKnocked=false, CheckForcefield=false, CheckKnife=false }
    local last_shot = 0
    local main_remote = ReplicatedStorage:FindFirstChild("MAINEVENT") or ReplicatedStorage:FindFirstChild("MainEvent")
    local function has_char(p) return p and p.Character and p.Character:FindFirstChild("HumanoidRootPart") end
    local function is_knocked(p)
        if not has_char(p) then return false end
        local char = p.Character
        if char:GetAttribute("Knocked") then return true end
        local be = char:FindFirstChild("BodyEffects")
        if not be then return false end
        local ko = be:FindFirstChild("K.O")
        return ko and ko.Value or false
    end
    local function is_visible(targetPlayer)
        if not targetPlayer or not targetPlayer.Character then return false end
        local targetChar = targetPlayer.Character
        local head = targetChar:FindFirstChild("Head") or targetChar:FindFirstChild("HumanoidRootPart")
        if not head then return false end
        local origin = camera.CFrame.Position
        local dir = head.Position - origin
        if dir.Magnitude < 0.1 then return true end
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        local exclude = { camera, targetChar }
        if player.Character then table.insert(exclude, player.Character); for _, d in ipairs(player.Character:GetDescendants()) do table.insert(exclude, d) end end
        for _, d in ipairs(targetChar:GetDescendants()) do table.insert(exclude, d) end
        params.FilterDescendantsInstances = exclude
        params.IgnoreWater = true
        local result = workspace:Raycast(origin, dir, params)
        if not result then return true end
        return result.Instance and result.Instance:IsDescendantOf(targetChar) or false
    end
    local function local_has_katana()
        if not player.Character then return false end
        local tool = player.Character:FindFirstChildWhichIsA("Tool")
        if not tool then return false end
        return string.lower(tool.Name):find("katana", 1, true) ~= nil
    end
    local function has_forcefield(p)
        if not has_char(p) then return false end
        return p.Character:FindFirstChildOfClass("ForceField") ~= nil
    end
    local function get_equipped_gun()
        if not player.Character then return nil end
        local tool = player.Character:FindFirstChildWhichIsA("Tool")
        if not tool or not tool:FindFirstChild("Handle") then return nil end
        return tool
    end
    local function get_aim_ray()
        if UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then return camera.CFrame.Position, camera.CFrame.LookVector end
        local mousePos = UserInputService:GetMouseLocation(); local inset = GuiService:GetGuiInset()
        local ray = camera:ViewportPointToRay(mousePos.X - inset.X, mousePos.Y - inset.Y)
        return ray.Origin, ray.Direction
    end
    local function get_aim_screen_point()
        if UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then return Vector2.new(camera.ViewportSize.X/2, camera.ViewportSize.Y/2) end
        local mousePos = UserInputService:GetMouseLocation(); local inset = GuiService:GetGuiInset()
        return Vector2.new(mousePos.X - inset.X, mousePos.Y - inset.Y)
    end
    local function crosshair_hits_player(p)
        if not has_char(p) then return false end
        local origin, dir = get_aim_ray()
        local params = RaycastParams.new(); params.FilterType = Enum.RaycastFilterType.Exclude
        local filter = {}; if player.Character then table.insert(filter, player.Character) end
        params.FilterDescendantsInstances = filter; params.IgnoreWater = true
        local hit = workspace:Raycast(origin, dir.Unit * 1000, params)
        if not hit or not hit.Instance then return false end
        return hit.Instance:IsDescendantOf(p.Character)
    end
    local function get_aimed_player()
        local origin, dir = get_aim_ray()
        local params = RaycastParams.new(); params.FilterType = Enum.RaycastFilterType.Exclude
        local filter = {}; if player.Character then table.insert(filter, player.Character) end
        params.FilterDescendantsInstances = filter; params.IgnoreWater = true
        local hit = workspace:Raycast(origin, dir.Unit * 1000, params)
        if hit and hit.Instance then
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= player and has_char(p) and hit.Instance:IsDescendantOf(p.Character) then
                    if SETTINGS.CheckKnocked and is_knocked(p) then return nil end
                    if SETTINGS.CheckForcefield and has_forcefield(p) then return nil end
                    if SETTINGS.CheckWall and not is_visible(p) then return nil end
                    return p
                end
            end
        end
        local aimScreen = get_aim_screen_point(); local best, bestDist = nil, math.min(SETTINGS.AimRadius, 22)
        for _, p in ipairs(Players:GetPlayers()) do
            if p == player then continue end; if not has_char(p) then continue end
            if SETTINGS.CheckKnocked and is_knocked(p) then continue end
            if SETTINGS.CheckForcefield and has_forcefield(p) then continue end
            if SETTINGS.CheckWall and not is_visible(p) then continue end
            local part = ResolveMultiAimPart(p.Character, SETTINGS.HitParts)
            if part then
                local sp, on = camera:WorldToViewportPoint(part.Position)
                if on and sp.Z > 0 then
                    local d = (Vector2.new(sp.X, sp.Y) - aimScreen).Magnitude
                    if d < bestDist then bestDist, best = d, p end
                end
            end
        end
        if best and crosshair_hits_player(best) then return best end
        return nil
    end
    local function install_hooks()
        if M.hookInstalled then return end
        M.hookInstalled = true
        local oldNamecall
        oldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
            local nm = getnamecallmethod()
            if M.method == "Namecall" and not checkcaller() and M.state.isTargetting and M.state.target and nm == "FireServer" then
                local args = { ... }
                if typeof(args[1]) == "string" and typeof(args[2]) == "Vector3" then args[2] = M.state.predicted_position end
                return oldNamecall(self, table.unpack(args))
            end
            return oldNamecall(self, ...)
        end))
        local oldIndex
        oldIndex = hookmetamethod(game, "__index", newcclosure(function(self, key)
            if M.method == "Index" and not checkcaller() and M.state.isTargetting and M.state.target then
                local isMouse = false
                pcall(function() if typeof(self) == "Instance" and self:IsA("Mouse") then isMouse = true end end)
                if isMouse then
                    if key == "Hit" then return CFrame.new(M.state.predicted_position)
                    elseif key == "Target" then local char = M.state.target.Character; if char then local part = ResolveMultiAimPart(char, SETTINGS.HitParts); if part then return part end end
                    elseif key == "UnitRay" then local origin = camera.CFrame.Position; local dir = (M.state.predicted_position - origin).Unit; return Ray.new(origin, dir)
                    elseif key == "X" then return camera:WorldToViewportPoint(M.state.predicted_position).X
                    elseif key == "Y" then return camera:WorldToViewportPoint(M.state.predicted_position).Y
                    end
                end
            end
            return oldIndex(self, key)
        end))
        local oldRaycast
        oldRaycast = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
            local nm = getnamecallmethod()
            if M.method == "Raycast" and not checkcaller() and M.state.isTargetting and M.state.target then
                if nm == "Raycast" or nm == "FindPartOnRay" or nm == "FindPartOnRayWithWhitelist" or nm == "FindPartOnRayWithIgnoreList" or nm == "FindPartOnRayWithIgnoreList2" then
                    local args = { ... }
                    local origin = camera.CFrame.Position
                    local dir = (M.state.predicted_position - origin).Unit * 2000
                    if nm == "Raycast" then args[1] = origin; args[2] = dir
                    else args[1] = Ray.new(origin, dir) end
                    return oldRaycast(self, table.unpack(args))
                end
            end
            return oldRaycast(self, ...)
        end))
    end
    local function init()
        if M.initialized then return end; M.initialized = true
        install_hooks()
        RunService.Heartbeat:Connect(function()
            if not M.enabled then return end
            if tick() - last_shot < SETTINGS.FireDelay then return end
            if SETTINGS.CheckKnife and local_has_katana() then return end
            local gun = get_equipped_gun(); if not gun then return end
            local target = get_aimed_player(); if not target then return end
            local char = target.Character; local hrp = char and char:FindFirstChild("HumanoidRootPart"); if not hrp then return end
            local aimPart = ResolveMultiAimPart(char, SETTINGS.HitParts) or hrp
            local pos, vel = aimPart.Position, hrp.AssemblyLinearVelocity
            local predicted = Vector3.new(pos.X + vel.X*SETTINGS.HPrediction, pos.Y + vel.Y*SETTINGS.VPrediction, pos.Z)
            last_shot = tick()
            M.state.target = target
            M.state.predicted_position = predicted
            M.state.isTargetting = true
            if M.method == "Namecall" then
                if SETTINGS.SilentAim and main_remote then
                    pcall(function() main_remote:FireServer("MOUSE", predicted) end)
                    pcall(function() main_remote:FireServer("MousePos", predicted) end)
                    pcall(function() main_remote:FireServer("UpdateMousePosI", predicted) end)
                    pcall(function() main_remote:FireServer("UpdateMousePos", predicted) end)
                end
            end
            pcall(function() gun:Activate() end)
            task.delay(0.15, function() if M.state.target == target then M.state.isTargetting = false end end)
        end)
    end
    function M.setEnabled(state) M.enabled = state and true or false; if M.enabled then init(); last_shot = 0 end end
    function M.setFireDelay(v) SETTINGS.FireDelay = tonumber(v) or SETTINGS.FireDelay end
    function M.setHPrediction(v) SETTINGS.HPrediction = tonumber(v) or SETTINGS.HPrediction end
    function M.setVPrediction(v) SETTINGS.VPrediction = tonumber(v) or SETTINGS.VPrediction end
    function M.setHitPart(parts)
        if type(parts) == "string" then SETTINGS.HitParts = { parts }
        elseif type(parts) == "table" then SETTINGS.HitParts = parts
        else SETTINGS.HitParts = { "Head" } end
        if #SETTINGS.HitParts == 0 then SETTINGS.HitParts = { "Head" } end
    end
    function M.setWallCheck(v) SETTINGS.CheckWall = v and true or false end
    function M.setKnifeCheck(v) SETTINGS.CheckKnife = v and true or false end
    function M.setForcefieldCheck(v) SETTINGS.CheckForcefield = v and true or false end
    function M.setKnockedCheck(v) SETTINGS.CheckKnocked = v and true or false end
    function M.setMethod(name)
        if name == "Namecall" or name == "Index" or name == "Raycast" then M.method = name end
    end
    return M
end)()

--velocity desync
local velocityDesync = (function()
    local state = { _init = true, enabled = false, savedCFrame = nil, savedVel = nil, savedAng = nil, conns = {} }
    local function getHRP()
        local Char = LP.Character
        if not Char then return nil, nil end
        return Char:FindFirstChild("HumanoidRootPart"), Char:FindFirstChildOfClass("Humanoid")
    end
    local function restore()
        local HRP = getHRP()
        if not HRP then return end
        if state.savedCFrame then HRP.CFrame = state.savedCFrame end
        if state.savedVel then HRP.AssemblyLinearVelocity = state.savedVel end
        if state.savedAng then HRP.AssemblyAngularVelocity = state.savedAng end
    end
    local function start()
        if state.enabled then return end
        state.enabled = true
        local HRP = getHRP()
        if HRP then
            state.savedCFrame = HRP.CFrame
            state.savedVel = HRP.AssemblyLinearVelocity
            state.savedAng = HRP.AssemblyAngularVelocity
        end
        state.conns[#state.conns + 1] = RunService.Heartbeat:Connect(function()
            if not state.enabled then return end
            local HRP, Hum = getHRP()
            if not HRP or not Hum or Hum.Health <= 0 then return end
            local realCFrame = HRP.CFrame
            local realVel = HRP.AssemblyLinearVelocity
            local realAng = HRP.AssemblyAngularVelocity
            state.savedCFrame = realCFrame
            HRP.CFrame = realCFrame * CFrame.new(9e9, 0, 9e9)
            RunService.RenderStepped:Wait()
            HRP.CFrame = realCFrame
            HRP.AssemblyLinearVelocity = realVel
            HRP.AssemblyAngularVelocity = realAng
        end)
        if not state._indexHook then
            local old
            old = hookmetamethod(game, "__index", newcclosure(function(self, key)
                if not checkcaller() and state.enabled and key == "CFrame" then
                    local HRP, Hum = getHRP()
                    if HRP and Hum and Hum.Health > 0 and self == HRP and state.savedCFrame then return state.savedCFrame end
                end
                return old(self, key)
            end))
            state._indexHook = old
        end
        if not state._newindexHook then
            local old
            old = hookmetamethod(game, "__newindex", newcclosure(function(self, key, value)
                if not checkcaller() and state.enabled then
                    local HRP = getHRP()
                    if HRP and self == HRP and (key == "AssemblyLinearVelocity" or key == "Velocity") then state.savedVel = value end
                end
                return old(self, key, value)
            end))
            state._newindexHook = old
        end
    end
    local function stop()
        if not state.enabled then return end
        state.enabled = false
        restore()
        for _, c in ipairs(state.conns) do if c and c.Disconnect then c:Disconnect() end end
        state.conns = {}
    end
    return function(enable)
        if enable == nil then if state.enabled then stop() else start() end
        elseif enable then start() else stop() end
        return state.enabled
    end
end)()

--invisible desync
local invisibleDesync = (function()
    local state = { enabled = false, lastCFrame = nil, conn = nil, hookInstalled = false }
    local function getHRP()
        local Char = LP.Character
        if not Char then return nil, nil end
        return Char:FindFirstChild("HumanoidRootPart"), Char:FindFirstChildOfClass("Humanoid")
    end
    local function start()
        if state.enabled then return end
        state.enabled = true
        if not state.conn then
            state.conn = RunService.Heartbeat:Connect(function()
                if not state.enabled then return end
                local HRP = getHRP()
                if not HRP then return end
                state.lastCFrame = HRP.CFrame
                HRP.CFrame = state.lastCFrame * CFrame.new(9e9, 0, 9e9)
                RunService.RenderStepped:Wait()
                if state.lastCFrame then HRP.CFrame = state.lastCFrame end
            end)
        end
        if not state.hookInstalled then
            state.hookInstalled = true
            local old
            old = hookmetamethod(game, "__index", newcclosure(function(self, key)
                if not checkcaller() and key == "CFrame" and state.enabled then
                    local HRP, Hum = getHRP()
                    if HRP and Hum and Hum.Health > 0 and self == HRP and state.lastCFrame then return state.lastCFrame end
                end
                return old(self, key)
            end))
        end
    end
    local function stop()
        if not state.enabled then return end
        state.enabled = false
        if state.conn then state.conn:Disconnect(); state.conn = nil end
    end
    return function(enable)
        if enable == nil then if state.enabled then stop() else start() end
        elseif enable then start() else stop() end
        return state.enabled
    end
end)()

--c-sync
local CSync = (function()
    local M = { config = { enabled=false, type="Static Local", staticX=5, staticY=0, staticZ=5, randomization=5, visualize=false, visualizeTracer=true, visualizeChar=false, visualizeColor=DARK_PURPLE, originalPosition=CFrame.new(1,1,1) } }
    local Drawing
    do
        local ok, res = pcall(function() return loadstring(game:HttpGet("https://raw.githubusercontent.com/linemaster2/storage/main/Drawing.lua"))() end)
        if ok then Drawing = res end
    end
    local tracer
    if Drawing then tracer = Drawing.new("Line"); tracer.Visible=false; tracer.Thickness=2 end
    local function worldToScreen(position) local pos, onScreen = camera:WorldToViewportPoint(position); return Vector2.new(pos.X, pos.Y), onScreen end
    local function randomVector3(amount) return Vector3.new(math.random(-amount*100,amount*100)/100, math.random(-amount*100,amount*100)/100, math.random(-amount*100,amount*100)/100) end
    local function cloneCharacter(plr, transparency, color, material)
        if not plr.Character then return nil end
        plr.Character.Archivable = true
        local clone = plr.Character:Clone()
        clone.Parent = Workspace
        plr.Character.Archivable = false
        for _, part in ipairs(clone:GetChildren()) do
            if part:IsA("Accessory") then part:Destroy()
            elseif part:IsA("BasePart") then
                part.Anchored, part.CanCollide = true, false
                if part:IsA("MeshPart") then part.Color=color; part.Material=Enum.Material[material]; part.Transparency=transparency end
                if part.Name == "Head" then local face = part:FindFirstChild("face"); if face then face:Destroy() end end
            end
        end
        return clone
    end
    local chams
    local function rebuildChams()
        if chams then chams:Destroy() end
        chams = cloneCharacter(LP, 0.7, M.config.visualizeColor, "Neon")
        if chams then local hrp = chams:FindFirstChild("HumanoidRootPart"); if hrp then chams.PrimaryPart = hrp end; chams.Parent = nil end
    end
    if LP.Character then rebuildChams() end
    LP.CharacterAdded:Connect(function() task.wait(1) rebuildChams() end)
    local function updateChams(desyncedCFrame, color)
        if not chams or not LP.Character then return end
        local hrp = LP.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        for _, part in ipairs(chams:GetChildren()) do
            local actualPart = LP.Character:FindFirstChild(part.Name)
            if actualPart and part:IsA("MeshPart") then part.CFrame=actualPart.CFrame; part.Color=color end
        end
        chams:PivotTo(desyncedCFrame)
    end
    RunService.Heartbeat:Connect(function()
        local char = LP.Character
        local hrp  = char and char:FindFirstChild("HumanoidRootPart")
        if not hrp or not M.config.enabled then
            if tracer then tracer.Visible = false end
            if chams  then chams.Parent   = nil    end
            return
        end
        local desyncCFrame
        local t = M.config.type
        if t == "Static Local" or t == "Static Target" then desyncCFrame = hrp.CFrame + Vector3.new(M.config.staticX, M.config.staticY, M.config.staticZ)
        elseif t == "Local Random" or t == "Target Random" then desyncCFrame = hrp.CFrame + randomVector3(M.config.randomization)
        else desyncCFrame = hrp.CFrame end
        M.config.originalPosition = hrp.CFrame
        if M.config.visualize and Drawing then
            if M.config.visualizeTracer then
                local from, fromOn = worldToScreen(hrp.Position)
                local to, toOn = worldToScreen(desyncCFrame.Position)
                tracer.Visible = (fromOn or toOn); tracer.From = from; tracer.To = to; tracer.Color = M.config.visualizeColor
            else tracer.Visible = false end
            if M.config.visualizeChar and chams then chams.Parent = Workspace; updateChams(desyncCFrame, M.config.visualizeColor)
            else if chams then chams.Parent = nil end end
        else
            if tracer then tracer.Visible = false end
            if chams then chams.Parent = nil end
        end
        hrp.CFrame = desyncCFrame
        RunService.RenderStepped:Wait()
        hrp.CFrame = M.config.originalPosition
    end)
    pcall(function()
        if getrawmetatable and setreadonly and checkcaller then
            local mt = getrawmetatable(game)
            if mt then
                local oldIndex = mt.__index
                setreadonly(mt, false)
                local newIndex = function(self, key)
                    if not checkcaller() and M.config.enabled and key == "CFrame" and LP.Character and self == LP.Character:FindFirstChild("HumanoidRootPart") then return M.config.originalPosition end
                    return oldIndex(self, key)
                end
                mt.__index = newcclosure and newcclosure(newIndex) or newIndex
                setreadonly(mt, true)
            end
        end
    end)
    function M.setEnabled(v) M.config.enabled = v and true or false; if not M.config.enabled then if tracer then tracer.Visible = false end; if chams then chams.Parent = nil end end end
    function M.setType(v) M.config.type = v end
    function M.setStatic(axis, v) if axis == "X" then M.config.staticX = v elseif axis == "Y" then M.config.staticY = v elseif axis == "Z" then M.config.staticZ = v end end
    function M.setRandom(v) M.config.randomization = v end
    function M.setVisualize(v) M.config.visualize = v and true or false end
    function M.setColor(c) M.config.visualizeColor = c; if chams then for _, p in ipairs(chams:GetChildren()) do if p:IsA("MeshPart") then p.Color = c end end end end
    function M.setTracer(v) M.config.visualizeTracer = v and true or false end
    function M.setChar(v) M.config.visualizeChar = v and true or false end
    function M.resetAll() M.config.enabled = false; M.config.visualize = false; if tracer then tracer.Visible = false end; if chams then chams.Parent = nil end end
    return M
end)()

--cframe speed
local CFrameSpeed = (function()
    local M = { enabled = false, speed = 100 }
    local connection, characterConn, deathConn
    local function moveCharacter(dt)
        if not M.enabled then return end
        local char = player.Character; if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        if not hrp or not humanoid then return end
        local dir = humanoid.MoveDirection
        if dir.Magnitude < 0.01 then return end
        hrp.CFrame = hrp.CFrame + dir.Unit * M.speed * dt
    end
    local function startCFrame() if connection then return end; connection = RunService.RenderStepped:Connect(moveCharacter) end
    local function stopCFrame() if connection then connection:Disconnect(); connection = nil end end
    local function onCharacterAdded(char)
        stopCFrame()
        if deathConn then deathConn:Disconnect(); deathConn = nil end
        local hum = char:WaitForChild("Humanoid", 5)
        if not hum then return end
        if M.enabled then startCFrame() end
        deathConn = hum.Died:Connect(function() stopCFrame() end)
    end
    if player.Character then onCharacterAdded(player.Character) end
    characterConn = player.CharacterAdded:Connect(onCharacterAdded)
    function M.setEnabled(v) M.enabled = v and true or false; if M.enabled then startCFrame() else stopCFrame() end end
    function M.setSpeed(v) M.speed = math.clamp(tonumber(v) or 100, 1, 100) end
    return M
end)()

--fly
local Fly = (function()
    local M = { enabled = false, initialized = false, speed = 50, onStateChange = nil }
    local CONFIG = { Speed = 50, BoostMultiplier = 2.5, ToggleKey = Enum.KeyCode.F, JumpHoldTime = 0.15, MaxPitchFactor = 1.0 }
    local IS_MOBILE = UserInputService.TouchEnabled
    local flying, boost, upHeld, downHeld, jumpUpExpire = false, false, false, false, 0
    local bodyVelocity, humanoid, rootPart
    local savedWalkSpeed, savedJumpPower, savedJumpHeight
    local function setJumpButtonVisible(visible)
        if not IS_MOBILE then return end
        local pg = player:FindFirstChild("PlayerGui"); if not pg then return end
        local touchGui = pg:FindFirstChild("TouchGui"); if not touchGui then return end
        local cf = touchGui:FindFirstChild("TouchControlFrame"); if not cf then return end
        local jb = cf:FindFirstChild("JumpButton"); if jb then jb.Visible = visible end
    end
    local function fireStateChange() if M.onStateChange then pcall(M.onStateChange, flying) end end
    local function startFly()
        if flying then return end
        local char = player.Character; if not char then return end
        rootPart = char:FindFirstChild("HumanoidRootPart")
        humanoid = char:FindFirstChildOfClass("Humanoid")
        if not rootPart or not humanoid then return end
        savedWalkSpeed = humanoid.WalkSpeed; savedJumpPower = humanoid.JumpPower; savedJumpHeight = humanoid.JumpHeight
        humanoid.WalkSpeed = 0; humanoid.JumpPower = 0; humanoid.JumpHeight = 0
        bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.MaxForce = Vector3.new(1e5, 1e5, 1e5); bodyVelocity.Velocity = Vector3.zero; bodyVelocity.Parent = rootPart
        flying = true; boost = false; upHeld = false; downHeld = false
        setJumpButtonVisible(false); fireStateChange()
    end
    local function stopFly()
        if not flying then return end
        flying = false; boost = false; upHeld = false; downHeld = false
        if bodyVelocity then bodyVelocity:Destroy(); bodyVelocity = nil end
        if humanoid then humanoid.WalkSpeed = savedWalkSpeed or 16; humanoid.JumpPower = savedJumpPower or 50; humanoid.JumpHeight = savedJumpHeight or 7.2 end
        setJumpButtonVisible(true); fireStateChange()
    end
    function M.toggle() if flying then stopFly() else startFly() end end
    function M.isOn() return flying end
    function M.setEnabled(state) if state then M.init(); startFly() else stopFly() end end
    function M.setSpeed(v) M.speed = math.clamp(tonumber(v) or 50, 1, 100) end
    function M.init()
        if M.initialized then return end; M.initialized = true
        RunService.RenderStepped:Connect(function()
            if not flying then return end
            if not rootPart or not rootPart.Parent or not bodyVelocity or not humanoid then stopFly(); return end
            local move = Vector3.zero
            local md = humanoid.MoveDirection
            if md.Magnitude > 0.01 then
                local localDir = camera.CFrame:VectorToObjectSpace(md)
                local forwardAmt = -localDir.Z
                local rightAmt = localDir.X
                local look = camera.CFrame.LookVector
                if CONFIG.MaxPitchFactor < 1 then
                    local flat = Vector3.new(look.X, 0, look.Z)
                    if flat.Magnitude > 0 then
                        flat = flat.Unit
                        local pitch = math.asin(math.clamp(look.Y, -1, 1))
                        local maxP = math.asin(CONFIG.MaxPitchFactor)
                        pitch = math.clamp(pitch, -maxP, maxP)
                        local horiz = math.cos(pitch)
                        look = Vector3.new(flat.X*horiz, math.sin(pitch), flat.Z*horiz).Unit
                    end
                end
                move += look * forwardAmt
                move += camera.CFrame.RightVector * rightAmt
            end
            local now = tick()
            if upHeld or (now < jumpUpExpire) then move += Vector3.yAxis end
            if downHeld then move -= Vector3.yAxis end
            local speed = M.speed * (boost and CONFIG.BoostMultiplier or 1)
            if move.Magnitude > 0 then bodyVelocity.Velocity = move.Unit * speed else bodyVelocity.Velocity = Vector3.zero end
        end)
        UserInputService.InputBegan:Connect(function(input, gameProcessed)
            if gameProcessed then return end
            if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
            local key = input.KeyCode
            if key == CONFIG.ToggleKey then M.toggle(); return end
            if not flying then return end
            if key == Enum.KeyCode.Space or key == Enum.KeyCode.E then upHeld = true
            elseif key == Enum.KeyCode.LeftControl or key == Enum.KeyCode.Q then downHeld = true
            elseif key == Enum.KeyCode.LeftShift or key == Enum.KeyCode.RightShift then boost = true end
        end)
        UserInputService.InputEnded:Connect(function(input)
            if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
            local key = input.KeyCode
            if key == Enum.KeyCode.Space or key == Enum.KeyCode.E then upHeld = false
            elseif key == Enum.KeyCode.LeftControl or key == Enum.KeyCode.Q then downHeld = false
            elseif key == Enum.KeyCode.LeftShift or key == Enum.KeyCode.RightShift then boost = false end
        end)
        UserInputService.JumpRequest:Connect(function() if flying and IS_MOBILE then jumpUpExpire = tick() + CONFIG.JumpHoldTime end end)
        player.CharacterAdded:Connect(function() if flying then stopFly() end; rootPart = nil; humanoid = nil end)
    end
    return M
end)()

--walkspeed
local WalkSpeed = (function()
    local M = { enabled = false, initialized = false, speed = 16 }
    local conn, bv, char, hum, root
    local function cleanup()
        if conn then conn:Disconnect(); conn = nil end
        if bv and bv.Parent then bv:Destroy() end
        bv = nil
    end
    local function setup()
        cleanup()
        char = player.Character; if not char then return end
        hum = char:FindFirstChildOfClass("Humanoid"); root = char:FindFirstChild("HumanoidRootPart")
        if not hum or not root then return end
        if root:FindFirstChild("SpeedBypass") then root.SpeedBypass:Destroy() end
        bv = Instance.new("BodyVelocity"); bv.Name = "SpeedBypass"; bv.MaxForce = Vector3.new(math.huge, 0, math.huge); bv.Velocity = Vector3.zero; bv.Parent = root
        conn = RunService.RenderStepped:Connect(function()
            if not M.enabled then return end
            if not bv or not bv.Parent or not hum or not hum.Parent then return end
            if hum.MoveDirection.Magnitude > 0 then bv.Velocity = Vector3.new(hum.MoveDirection.X * M.speed, 0, hum.MoveDirection.Z * M.speed)
            else bv.Velocity = Vector3.zero end
        end)
    end
    function M.setEnabled(v) M.enabled = v and true or false; if M.enabled then M.init(); setup() else cleanup() end end
    function M.setSpeed(v) M.speed = math.clamp(tonumber(v) or 16, 1, 100) end
    function M.init() if M.initialized then return end; M.initialized = true; player.CharacterAdded:Connect(function() task.wait(0.5); if M.enabled then setup() end end) end
    return M
end)()

--jumppower
local JumpPower = (function()
    local M = { enabled = false, initialized = false, power = 50 }
    local hookedHum = nil
    local oldNewIndex = nil
    local function applyToHumanoid(hum) if not hum then return end; pcall(function() hum.UseJumpPower = true; hum.JumpPower = M.power end); hookedHum = hum end
    local function installHook()
        if oldNewIndex then return end
        oldNewIndex = hookmetamethod(game, "__newindex", newcclosure(function(self, key, value)
            if not checkcaller() and M.enabled and self == hookedHum and key == "JumpPower" then
                if value ~= M.power then return end
            end
            return oldNewIndex(self, key, value)
        end))
    end
    local function setup()
        local char = player.Character; if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid"); if not hum then return end
        applyToHumanoid(hum); installHook()
    end
    function M.setEnabled(v) M.enabled = v and true or false; if M.enabled then M.init(); setup() else hookedHum = nil end end
    function M.setPower(v) M.power = math.clamp(tonumber(v) or 50, 1, 100); if M.enabled and hookedHum then pcall(function() hookedHum.UseJumpPower = true; hookedHum.JumpPower = M.power end) end end
    function M.init() if M.initialized then return end; M.initialized = true; player.CharacterAdded:Connect(function() task.wait(0.5); if M.enabled then setup() end end) end
    return M
end)()

--anti mod
local AntiMod = (function()
    local STAFF_GROUP_ID = 693335996
    local SCAN_DELAY = 2
    local JOIN_CHECK_DELAY = 1
    local M = { enabled = false }
    local trackedStaff = {}
    local conns = {}
    local scanTask = nil
    local function alert(title, text) notify(title, text, "warn"); warn(("[ANTI-MOD] %s | %s"):format(title, text)) end
    local function GetModCount() local count = 0; for _ in pairs(trackedStaff) do count = count + 1 end; return count end
    local function IsMod(player) if not player or not player.Parent then return false end; local ok, result = pcall(function() return player:IsInGroup(STAFF_GROUP_ID) end); return ok and result == true end
    local function GetRole(player) local ok, role = pcall(function() return player:GetRoleInGroup(STAFF_GROUP_ID) end); if ok and role and role ~= "" then return role end; return "Staff" end
    local function RegisterMod(player) if not trackedStaff[player.UserId] then local role = GetRole(player); trackedStaff[player.UserId] = { name = player.Name, role = role }; return role end; return trackedStaff[player.UserId].role end
    local function UnregisterMod(player) local entry = trackedStaff[player.UserId]; trackedStaff[player.UserId] = nil; return entry end
    local function CheckForMods()
        trackedStaff = {}
        local found = {}
        for _, plr in ipairs(Players:GetPlayers()) do if plr ~= LP and IsMod(plr) then local role = RegisterMod(plr); table.insert(found, ("%s (%s)"):format(plr.Name, role)) end end
        if #found > 0 then alert("Staff detected!", table.concat(found, ", ")) end
        return #found
    end
    local function start()
        scanTask = task.spawn(function() task.wait(SCAN_DELAY); if not M.enabled then return end; if CheckForMods() == 0 then notify("anti mod", "server is clean — no staff detected", "success") end end)
        conns[#conns + 1] = Players.PlayerAdded:Connect(function(plr) task.wait(JOIN_CHECK_DELAY); if not M.enabled then return end; if plr == LP then return end; if IsMod(plr) then local role = RegisterMod(plr); alert("Staff detected!", ("%s (%s) — %d staff in server"):format(plr.Name, role, GetModCount())) end end)
        conns[#conns + 1] = Players.PlayerRemoving:Connect(function(plr) if not M.enabled then return end; local entry = UnregisterMod(plr); if entry then notify("staff left", ("%s (%s) — %d staff remaining"):format(entry.name, entry.role, GetModCount()), "warn") end end)
    end
    local function stop()
        if scanTask then pcall(task.cancel, scanTask); scanTask = nil end
        for _, c in ipairs(conns) do if c and c.Disconnect then pcall(function() c:Disconnect() end) end end
        conns = {}
        trackedStaff = {}
    end
    function M.setEnabled(v)
        local want = v and true or false
        if want == M.enabled then return end
        M.enabled = want
        if want then start(); notify("anti mod", "enabled", "success") else stop(); notify("anti mod", "disabled", "warn") end
    end
    return M
end)()

--hit sounds
local HitSounds = (function()
    local SOUNDS = {
        ["Call of Duty"] = "rbxassetid://5952120301", Bubble = "rbxassetid://6534947588", Error = "rbxassetid://160715357",
        Lazer = "rbxassetid://130791043", Pop = "rbxassetid://198598793", OSU = "rbxassetid://7147454322",
        Neverlose = "rbxassetid://7216848832", Bameware = "rbxassetid://3124331820", Hitmarker = "rbxassetid://160432334",
        skeet = "rbxassetid://4817809188", Rust = "rbxassetid://5043539486", ["Bow Hit"] = "rbxassetid://1053296915",
        Bow = "rbxassetid://3442683707", ["TF2 Hitsound"] = "rbxassetid://3455144981", ["TF2 Critical"] = "rbxassetid://296102734",
    }
    local State = { Enabled=false, Sound="Hitmarker", Volume=5, HitWindow=0.5, Cooldown=0.05, LastAttack=0, LastPlay=0, LastHealth={} }
    local function PlaySound()
        local id = SOUNDS[State.Sound]; if not id then return end
        local sound = Instance.new("Sound"); sound.SoundId = id; sound.Volume = State.Volume; sound.Parent = Workspace; sound:Play()
        local cleaned = false
        local function cleanup() if cleaned then return end; cleaned = true; if sound and sound.Parent then sound:Destroy() end end
        sound.Ended:Connect(cleanup); task.delay(5, cleanup)
    end
    local function MarkAttack() State.LastAttack = tick() end
    local function HookTool(tool) if tool:IsA("Tool") then tool.Activated:Connect(MarkAttack) end end
    local function HookCharacter(char) for _, child in ipairs(char:GetChildren()) do HookTool(child) end; char.ChildAdded:Connect(function(child) if child:IsA("Tool") then HookTool(child) end end) end
    if LP.Character then HookCharacter(LP.Character) end
    LP.CharacterAdded:Connect(HookCharacter)
    pcall(function()
        local oldNamecall
        oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
            if getnamecallmethod() == "FireServer" and checkcaller() then
                local args = {...}
                if typeof(args[1]) == "string" then local lower = string.lower(args[1]); if lower:find("shoot") or lower:find("fire") or lower:find("hit") or lower:find("damage") or lower:find("attack") or lower:find("swing") or lower:find("melee") or lower:find("punch") then MarkAttack() end end
                if typeof(args[1]) == "Vector3" or typeof(args[2]) == "Vector3" then MarkAttack() end
            end
            return oldNamecall(self, ...)
        end)
    end)
    local connection = RunService.Heartbeat:Connect(function()
        if not State.Enabled then return end
        local now = tick()
        if now - State.LastPlay < State.Cooldown then for _, p in ipairs(Players:GetPlayers()) do if p ~= LP and p.Character then local hum = p.Character:FindFirstChildOfClass("Humanoid"); if hum then State.LastHealth[p.UserId] = hum.Health end end end; return end
        local attackedRecently = (now - State.LastAttack) < State.HitWindow
        for _, p in ipairs(Players:GetPlayers()) do
            if p == LP or not p.Character then continue end
            local hum = p.Character:FindFirstChildOfClass("Humanoid"); if not hum then continue end
            local health, lastHealth = hum.Health, State.LastHealth[p.UserId] or hum.Health
            if health < lastHealth and attackedRecently then PlaySound(); State.LastPlay = now end
            State.LastHealth[p.UserId] = health
        end
    end)
    LP.CharacterAdded:Connect(function() State.LastHealth = {} end)
    Players.PlayerRemoving:Connect(function(p) State.LastHealth[p.UserId] = nil end)
    return {
        SetEnabled = function(v) State.Enabled = v and true or false end,
        SetSound = function(name) if SOUNDS[name] then State.Sound = name end end,
        SetVolume = function(v) State.Volume = math.clamp(tonumber(v) or 5, 0, 10) end,
        SetHitWindow = function(v) State.HitWindow = tonumber(v) or 0.5 end,
        GetSounds = function() return SOUNDS end,
        IsEnabled = function() return State.Enabled end,
        Destroy = function() if connection then connection:Disconnect() connection = nil end State.LastHealth = {} end,
    }
end)()

--knock stomp
local KnockStomp = (function()
    local State = { knockstomp = { isactive=false, originalcframe=nil, targetName=nil } }
    local function hasCharacter(plr) return plr and plr.Character and plr.Character:FindFirstChild("Humanoid") and plr.Character:FindFirstChild("HumanoidRootPart") end
    local function isKnocked(plr)
        if not hasCharacter(plr) then return false end
        local char = plr.Character
        if char:GetAttribute("Knocked") then return true end
        local bodyEffects = char:FindFirstChild("BodyEffects")
        if bodyEffects and bodyEffects:FindFirstChild("K.O") and bodyEffects["K.O"].Value then return true end
        return false
    end
    local function isDead(plr)
        if not (plr and plr.Character) then return true end
        local char = plr.Character
        if char:GetAttribute("Dead") then return true end
        local hum = char:FindFirstChildOfClass("Humanoid"); if hum and hum.Health <= 0 then return true end
        return false
    end
    local M = {}
    function M.FindTargetKnocked()
        local name = State.knockstomp.targetName; if not name or name == "" then return nil, nil, nil end
        local plr = Players:FindFirstChild(name); if not plr or plr == LP or not plr.Character or isDead(plr) or not isKnocked(plr) then return nil, nil, nil end
        local folder = Workspace:FindFirstChild(plr.Name)
        if folder and folder:FindFirstChild("HB") then return folder.HB, plr.Character, plr end
        local hrp = plr.Character:FindFirstChild("HumanoidRootPart"); if hrp then return hrp, plr.Character, plr end
        return nil, nil, nil
    end
    function M.Loop()
        while State.knockstomp.isactive do
            local char = LP.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                local hrp = char.HumanoidRootPart
                local hitbox, targetChar, targetPlr = M.FindTargetKnocked()
                if hitbox and targetPlr then
                    State.knockstomp.originalcframe = hrp.CFrame
                    local pos = hitbox.Position
                    hrp.CFrame = CFrame.new(pos.X, pos.Y, pos.Z)
                    hrp.Velocity = Vector3.new(0, 0, 0); hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                    while not (not isKnocked(targetPlr) or isDead(targetPlr) or not State.knockstomp.isactive) do
                        if hitbox and hitbox.Parent then local p = hitbox.Position; hrp.CFrame = CFrame.new(p.X, p.Y, p.Z); hrp.Velocity = Vector3.new(0, 0, 0); hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0) end
                        pcall(function() ReplicatedStorage.MainEvent:FireServer("Stomp") end)
                        pcall(function() ReplicatedStorage.MAINEVENT:FireServer("STOMP") end)
                        task.wait(0.05)
                    end
                    if State.knockstomp.originalcframe then hrp.CFrame = State.knockstomp.originalcframe; hrp.Velocity = Vector3.new(0, 0, 0); hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0) end
                end
            end
            task.wait(0.3)
        end
    end
    function M.setTargetName(name) State.knockstomp.targetName = name end
    function M.Start() if State.knockstomp.isactive then return end; State.knockstomp.isactive = true; task.spawn(M.Loop) end
    function M.Stop()
        State.knockstomp.isactive = false; State.knockstomp.targetName = nil
        local char = LP.Character
        if char and char:FindFirstChild("HumanoidRootPart") and State.knockstomp.originalcframe then local hrp = char.HumanoidRootPart; hrp.CFrame = State.knockstomp.originalcframe; hrp.Velocity = Vector3.new(0, 0, 0); hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0) end
        State.knockstomp.originalcframe = nil
    end
    return M
end)()

--auto kill
local AutoKill = (function()
    local M = { enabled = false }
    local S = {
        weapon     = "Katana",
        clickDelay = 0.02,
        layOffset  = 2.5,
        sleepPose  = true,
        autoStomp  = true,
        predict    = 0.05,
    }
    local WEAPONS = { Katana = "katana", USP = "usp" }
    local targetName, conn, lastClick = nil, nil, 0
    local eliminated = {}
    local cachedTool, nextScan = nil, 0
    local lastTime, lastGoal = 0, nil

    local function notify(title, text)
        if _G.nebula_notify then pcall(_G.nebula_notify, title, text) end
    end

    local function getChar() return player.Character end

    local function findTool(key)
        local char = getChar()
        if not char then return nil, false end
        for _, c in ipairs(char:GetChildren()) do
            if c:IsA("Tool") and string.find(string.lower(c.Name), key, 1, true) then return c, true end
        end
        local backpack = player:FindFirstChildOfClass("Backpack")
        if backpack then
            for _, c in ipairs(backpack:GetChildren()) do
                if c:IsA("Tool") and string.find(string.lower(c.Name), key, 1, true) then return c, false end
            end
        end
        return nil, false
    end

    local function equipWeapon(hum)
        local key = WEAPONS[S.weapon] or "katana"
        if cachedTool and cachedTool.Parent == getChar() then return cachedTool end
        local now = os.clock()
        if now < nextScan then return nil end
        nextScan = now + 0.2
        local tool, equipped = findTool(key)
        if tool and not equipped and hum then
            pcall(function() hum:EquipTool(tool) end)
            tool, equipped = findTool(key)
        end
        cachedTool = (tool and equipped) and tool or nil
        return cachedTool
    end

    local stompConn
    local function resolveStomp()
        local event = ReplicatedStorage:FindFirstChild("MainEvent") or ReplicatedStorage:FindFirstChild("MAINEVENT")
        if not event then return nil, nil, nil end
        local arg = (event.Name == "MAINEVENT") and "STOMP" or "Stomp"
        return event, arg, event.Name
    end

    local function startStomp()
        if stompConn or not S.autoStomp then return end
        local event, arg = resolveStomp()
        if not event or not arg then return end
        stompConn = RunService.Heartbeat:Connect(function()
            if not M.enabled or not S.autoStomp then
                if stompConn then stompConn:Disconnect(); stompConn = nil end
                return
            end
            if not event.Parent then
                event, arg = resolveStomp()
                if not event or not arg then
                    if stompConn then stompConn:Disconnect(); stompConn = nil end
                    return
                end
            end
            pcall(function() event:FireServer(arg) end)
        end)
    end

    local function stopStomp()
        if stompConn then
            stompConn:Disconnect()
            stompConn = nil
        end
    end

    local POSE_ROT = {
        ["Neck"] = CFrame.Angles(math.rad(12), 0, 0),
        ["Right Shoulder"] = CFrame.Angles(0, 0, math.rad(-16)),
        ["Left Shoulder"] = CFrame.Angles(0, 0, math.rad(16)),
        ["Right Hip"] = CFrame.Angles(0, 0, math.rad(-8)),
        ["Left Hip"] = CFrame.Angles(0, 0, math.rad(8)),
        ["RightUpperArm"] = CFrame.Angles(0, 0, math.rad(-16)),
        ["LeftUpperArm"] = CFrame.Angles(0, 0, math.rad(16)),
        ["RightElbow"] = CFrame.Angles(math.rad(-12), 0, 0),
        ["LeftElbow"] = CFrame.Angles(math.rad(-12), 0, 0),
        ["RightKnee"] = CFrame.Angles(math.rad(10), 0, 0),
        ["LeftKnee"] = CFrame.Angles(math.rad(10), 0, 0),
    }
    local poseChar, poseJoints, poseBase, poseFrozen = nil, nil, {}, false

    local function clearPose()
        for joint, c0 in pairs(poseBase) do
            pcall(function() joint.C0 = c0 end)
        end
        poseChar, poseJoints, poseBase, poseFrozen = nil, nil, {}, false
    end

    local function applyPose(char)
        if not char then return end
        if poseChar ~= char then
            poseBase, poseJoints, poseFrozen = {}, {}, false
            poseChar = char
            for _, item in ipairs(char:GetDescendants()) do
                if item:IsA("Motor6D") and POSE_ROT[item.Name] then
                    poseBase[item] = item.C0
                    table.insert(poseJoints, item)
                end
            end
        end
        if not poseFrozen then
            poseFrozen = true
            local hum = char:FindFirstChildOfClass("Humanoid")
            local animator = hum and hum:FindFirstChildOfClass("Animator")
            if animator then
                pcall(function()
                    for _, track in ipairs(animator:GetPlayingAnimationTracks()) do
                        track:Stop(0)
                    end
                end)
            end
        end
        for _, joint in ipairs(poseJoints) do
            joint.C0 = poseBase[joint] * POSE_ROT[joint.Name]
        end
    end

    local function restore()
        local char = getChar()
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        local root = char:FindFirstChild("HumanoidRootPart")
        if hum then
            hum.PlatformStand = false
            hum.AutoRotate = true
            hum.WalkSpeed = 16
            hum.JumpPower = 50
            hum.JumpHeight = 7.2
        end
        if root then
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
        end
        clearPose()
        lastGoal = nil
    end

    local function resolveTarget()
        if not targetName or targetName == "" or targetName == player.Name then return nil end
        local p = Players:FindFirstChild(targetName)
        if not p or p == player then return nil end
        return p
    end

    local function isEliminated(char, hum)
        if not char or not hum then return false end
        if hum.Health <= 0 then return true end
        if char:GetAttribute("Dead") then return true end
        local bodyFx = char:FindFirstChild("BodyEffects")
        if bodyFx then
            local ko = bodyFx:FindFirstChild("K.O")
            if ko and ko.Value then return true end
        end
        return false
    end

    local function update(dt)
        if not M.enabled then return end
        local plr = resolveTarget()
        if not plr then return end

        local char = getChar()
        local myRoot = char and char:FindFirstChild("HumanoidRootPart")
        local myHum = char and char:FindFirstChildOfClass("Humanoid")
        if not myRoot or not myHum or myHum.Health <= 0 then return end

        local tgtChar = plr.Character
        local tgtRoot = tgtChar and tgtChar:FindFirstChild("HumanoidRootPart")
        local tgtHum = tgtChar and tgtChar:FindFirstChildOfClass("Humanoid")
        if not tgtRoot or not tgtHum then
            lastGoal = nil
            stopStomp()
            return
        end

        if isEliminated(tgtChar, tgtHum) then
            if not eliminated[plr] then
                eliminated[plr] = true
                startStomp()
                notify("auto kill", tostring(plr.Name) .. " eliminated")
                restore()
            end
            return
        end

        eliminated[plr] = nil
        stopStomp()

        dt = math.clamp(dt or (1 / 60), 1 / 240, 1 / 15)
        local now = os.clock()

        local pos = tgtRoot.Position
        local vel = tgtRoot.AssemblyLinearVelocity

        if S.predict > 0 then
            pos = pos + Vector3.new(vel.X, 0, vel.Z) * S.predict
        end

        local goal = Vector3.new(pos.X, pos.Y - S.layOffset, pos.Z)

        local flat = Vector3.new(goal.X - myRoot.Position.X, 0, goal.Z - myRoot.Position.Z)
        local yaw = 0
        if flat.Magnitude > 0.05 then
            yaw = math.atan2(flat.X, flat.Z)
        end

        local layCF = CFrame.new(goal.X, goal.Y, goal.Z) * CFrame.Angles(0, yaw, 0)
        if S.sleepPose then
            layCF = layCF * CFrame.Angles(math.rad(-90), 0, 0)
        end
        myRoot.CFrame = layCF

        if lastGoal then
            local moveVel = (goal - lastGoal) / dt
            if moveVel.Magnitude > 300 then
                moveVel = moveVel.Unit * 300
            end
            myRoot.AssemblyLinearVelocity = moveVel
        else
            myRoot.AssemblyLinearVelocity = Vector3.zero
        end
        myRoot.AssemblyAngularVelocity = Vector3.zero
        lastGoal = goal
        lastTime = now

        if S.sleepPose then
            myHum.PlatformStand = true
            applyPose(char)
        else
            myHum.PlatformStand = false
            clearPose()
        end
        myHum.AutoRotate = false
        myHum.WalkSpeed = 0
        myHum.JumpPower = 0
        myHum.JumpHeight = 0

        if now - lastClick >= S.clickDelay then
            local tool = equipWeapon(myHum)
            if tool then
                lastClick = now
                pcall(function() tool:Activate() end)
            end
        end
    end

    function M.setTargetName(name) targetName = name end
    function M.setWeapon(name)
        if WEAPONS[name] then
            if S.weapon ~= name then cachedTool = nil end
            S.weapon = name
        end
    end
    function M.setClickDelay(v) S.clickDelay = math.clamp(tonumber(v) or 0.02, 0.005, 0.5) end
    function M.setLayOffset(v) S.layOffset = math.clamp(tonumber(v) or 2.5, 0, 12) end
    function M.setSleepPose(v)
        S.sleepPose = v and true or false
        if not S.sleepPose then clearPose() end
    end
    function M.setAutoStomp(v)
        S.autoStomp = v and true or false
        if not S.autoStomp then stopStomp() end
    end
    function M.setPredict(v) S.predict = math.clamp(tonumber(v) or 0, 0, 0.3) end

    function M.setEnabled(v)
        M.enabled = v and true or false
        if M.enabled then
            eliminated = {}
            lastClick, nextScan, lastGoal = 0, 0, nil
            cachedTool = nil
            if not conn then
                conn = RunService.RenderStepped:Connect(function(dt)
                    local ok, err = pcall(update, dt)
                    if not ok then warn("[auto kill] " .. tostring(err)) end
                end)
            end
        else
            if conn then conn:Disconnect(); conn = nil end
            stopStomp()
            eliminated = {}
            cachedTool = nil
            restore()
        end
    end

    return M
end)()

--fling
local Fling = (function()
    local M = { enabled = false }
    local flingRunning = false; local savedFallenHeight = Workspace.FallenPartsDestroyHeight; local currentTarget = nil
    local function doSkidFling(TargetPlayer)
        local character = player.Character; local humanoid = character and character:FindFirstChildOfClass("Humanoid"); local rootPart = humanoid and humanoid.RootPart; local tChar = TargetPlayer.Character; if not tChar then return end
        local tHumanoid = tChar:FindFirstChildOfClass("Humanoid"); local tRootPart = tHumanoid and tHumanoid.RootPart; local tHead = tChar:FindFirstChild("Head"); local accessory = tChar:FindFirstChildOfClass("Accessory"); local handle = accessory and accessory:FindFirstChild("Handle")
        if not (character and humanoid and rootPart) then return end
        local oldPos; if rootPart.Velocity.Magnitude < 50 then oldPos = rootPart.CFrame end
        if tHumanoid and tHumanoid.Sit then return end
        if tHead then camera.CameraSubject = tHead elseif handle then camera.CameraSubject = handle elseif tHumanoid and tRootPart then camera.CameraSubject = tHumanoid end
        if not tChar:FindFirstChildWhichIsA("BasePart") then return end
        local function FPos(basePart, pos, ang) rootPart.CFrame = CFrame.new(basePart.Position) * pos * ang; character:SetPrimaryPartCFrame(CFrame.new(basePart.Position) * pos * ang); rootPart.Velocity = Vector3.new(9e7, 9e7 * 10, 9e7); rootPart.RotVelocity = Vector3.new(9e8, 9e8, 9e8) end
        local function SFBasePart(basePart)
            local timeToWait = 2; local startTime = tick(); local angle = 0
            repeat
                if rootPart and tHumanoid and M.enabled then
                    if basePart.Velocity.Magnitude < 50 then
                        angle = angle + 100
                        FPos(basePart, CFrame.new(0, 1.5, 0) + tHumanoid.MoveDirection * basePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(angle), 0, 0)); task.wait()
                        FPos(basePart, CFrame.new(0, -1.5, 0) + tHumanoid.MoveDirection * basePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(angle), 0, 0)); task.wait()
                        FPos(basePart, CFrame.new(0, 1.5, 0) + tHumanoid.MoveDirection, CFrame.Angles(math.rad(angle), 0, 0)); task.wait()
                        FPos(basePart, CFrame.new(0, -1.5, 0) + tHumanoid.MoveDirection, CFrame.Angles(math.rad(angle), 0, 0)); task.wait()
                    else
                        FPos(basePart, CFrame.new(0, 1.5, tHumanoid.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0)); task.wait()
                        FPos(basePart, CFrame.new(0, -1.5, -tHumanoid.WalkSpeed), CFrame.Angles(0, 0, 0)); task.wait()
                        FPos(basePart, CFrame.new(0, 1.5, tHumanoid.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0)); task.wait()
                        FPos(basePart, CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(90), 0, 0)); task.wait()
                    end
                end
            until startTime + timeToWait < tick() or not M.enabled
            pcall(function() Workspace.FallenPartsDestroyHeight = 0/0 end)
            local bv = Instance.new("BodyVelocity"); bv.Parent = rootPart; bv.Velocity = Vector3.new(0, 0, 0); bv.MaxForce = Vector3.new(9e9, 9e9, 9e9); humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
            if M.enabled then if tRootPart then SFBasePart(tRootPart) elseif tHead then SFBasePart(tHead) elseif handle then SFBasePart(handle) end end
            bv:Destroy(); humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true); camera.CameraSubject = humanoid
            if oldPos then
                local startT = tick()
                repeat rootPart.CFrame = oldPos * CFrame.new(0, .5, 0); character:SetPrimaryPartCFrame(oldPos * CFrame.new(0, .5, 0)); humanoid:ChangeState(Enum.HumanoidStateType.GettingUp); for _, part in pairs(character:GetChildren()) do if part:IsA("BasePart") then part.Velocity, part.RotVelocity = Vector3.new(), Vector3.new() end end; task.wait()
                until (rootPart.Position - oldPos.p).Magnitude < 25 or tick() - startT > 1
                pcall(function() Workspace.FallenPartsDestroyHeight = savedFallenHeight end)
            end
        end
        SFBasePart(tRootPart or tHead or handle)
    end
    function M.setTargetName(name) currentTarget = name end
    local function resolveTarget() if currentTarget and currentTarget ~= "" then local p = Players:FindFirstChild(currentTarget); if p and p ~= player and p.Character then return p end end; return nil end
    function M.setEnabled(v)
        M.enabled = v and true or false
        if M.enabled then
            if flingRunning then return end
            flingRunning = true
            task.spawn(function() while M.enabled do local t = resolveTarget(); if t and t ~= player and t.Character and t.Character:FindFirstChildOfClass("Humanoid") then pcall(doSkidFling, t) end task.wait(0.1) end flingRunning = false end)
        else pcall(function() Workspace.FallenPartsDestroyHeight = savedFallenHeight end) end
    end
    return M
end)()

--self auras
local SelfAuras = (function()
    local M = { enabled = false, color = nil, auras = { ["Angel Wings"]=false, ["Particle Aura"]=false, ["Earthquake"]=false, ["Halo"]=false, ["Saturn Ring"]=false } }
    local PURPLE = { Deep=Color3.fromRGB(60,0,110), Dark=Color3.fromRGB(100,20,180), Rich=Color3.fromRGB(138,43,226), Vivid=Color3.fromRGB(160,60,255), Bright=Color3.fromRGB(190,100,255), Light=Color3.fromRGB(215,150,255), Lavender=Color3.fromRGB(230,190,255), Pink=Color3.fromRGB(255,130,255), White=Color3.fromRGB(245,230,255) }
    local function shade(c, factor) local h, s, v = Color3.toHSV(c); if factor < 0 then v = math.clamp(v*(1+factor),0,1); s = math.clamp(s*(1+factor*0.5),0,1) else v = math.clamp(v+(1-v)*factor,0,1); s = math.clamp(s*(1-factor*0.5),0,1) end; return Color3.fromHSV(h, s, v) end
    local function palette() if not M.color then return PURPLE end; local base = M.color; return { Deep=shade(base,-0.75), Dark=shade(base,-0.5), Rich=shade(base,-0.25), Vivid=base, Bright=shade(base,0.20), Light=shade(base,0.45), Lavender=shade(base,0.70), Pink=shade(base,0.35), White=Color3.new(1,1,1) } end
    local function purple_gradient(reverse) local p = palette(); local seq = { ColorSequenceKeypoint.new(0.00,p.Deep), ColorSequenceKeypoint.new(0.35,p.Rich), ColorSequenceKeypoint.new(0.65,p.Bright), ColorSequenceKeypoint.new(1.00,p.Lavender) }; if reverse then local rev = {}; for i = #seq, 1, -1 do table.insert(rev, ColorSequenceKeypoint.new(1-seq[i].Time, seq[i].Value)) end; return ColorSequence.new(rev) end; return ColorSequence.new(seq) end
    local function purple_pink_gradient() local p = palette(); return ColorSequence.new({ ColorSequenceKeypoint.new(0.00,p.Deep), ColorSequenceKeypoint.new(0.30,p.Rich), ColorSequenceKeypoint.new(0.55,p.Pink), ColorSequenceKeypoint.new(0.80,p.Bright), ColorSequenceKeypoint.new(1.00,p.Lavender) }) end
    local function create_aura_effect(aura_type, attachment, parent_part)
        local emitters, extra_attachments = {}, {}
        if aura_type == "Angel Wings" then
            attachment.Name = "ParticleAttachment"; attachment.CFrame = CFrame.new(0,0,0,0.965,0.259,0,-0.259,0.965,0,0,0,1); attachment.Axis = Vector3.new(0.966,-0.259,0); attachment.SecondaryAxis = Vector3.new(0.259,0.966,0)
            local pe = Instance.new("ParticleEmitter"); pe.Name = "ParticleEmitter"; pe.Texture = "rbxassetid://14054635072"; pe.LockedToPart = true; pe.Brightness = 1.5; pe.LightEmission = 1; pe.LightInfluence = 0; pe.Orientation = Enum.ParticleOrientation.VelocityPerpendicular; pe.Size = NumberSequence.new(4); pe.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0,1), NumberSequenceKeypoint.new(0.5,0), NumberSequenceKeypoint.new(1,1) }); pe.Color = purple_gradient(); pe.Lifetime = NumberRange.new(1); pe.Rate = 10; pe.Rotation = NumberRange.new(0,360); pe.RotSpeed = NumberRange.new(30,60); pe.Speed = NumberRange.new(0.01); pe.SpreadAngle = Vector2.new(0.1)
            pe.Parent = attachment; table.insert(emitters, pe)
        elseif aura_type == "Particle Aura" then
            local ringAttachment = Instance.new("Attachment"); ringAttachment.Name = "ParticleAttachment"; ringAttachment.Parent = parent_part; ringAttachment.CFrame = CFrame.new(0,-3,0); ringAttachment.Axis = Vector3.new(1,0,0); ringAttachment.SecondaryAxis = Vector3.new(0,1,0)
            table.insert(extra_attachments, ringAttachment)
            local purpleColor = purple_gradient(); local purplePink = purple_pink_gradient()
            local props = { Brightness=2.5, LightEmission=1, LightInfluence=0, Orientation=Enum.ParticleOrientation.VelocityPerpendicular, LockedToPart=true, EmissionDirection=Enum.NormalId.Top, Lifetime=NumberRange.new(2,2), Rate=20, Rotation=NumberRange.new(0,360), Speed=NumberRange.new(0.001,0.001), SpreadAngle=Vector2.new(0.001,0.001) }
            local sizeLarge = NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.3,2),NumberSequenceKeypoint.new(0.6,5),NumberSequenceKeypoint.new(0.8,8),NumberSequenceKeypoint.new(1,12)})
            local sizeSmall = NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.3,1),NumberSequenceKeypoint.new(0.6,2.5),NumberSequenceKeypoint.new(0.8,4),NumberSequenceKeypoint.new(1,6)})
            local squashLight = NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(1,0.2)})
            local squashHeavy = NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(1,2)})
            local transFade = NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.2,0.3),NumberSequenceKeypoint.new(1,1)})
            local transQuick = NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(1,1)})
            local transMid = NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.2,0.6),NumberSequenceKeypoint.new(1,1)})
            local e1 = Instance.new("ParticleEmitter"); e1.Name = "ParticleEmitter1"; for k,v in pairs(props) do e1[k]=v end; e1.Size = sizeLarge; e1.Squash = squashLight; e1.Texture = "rbxassetid://7216855136"; e1.Transparency = transFade; e1.Color = purpleColor; e1.RotSpeed = NumberRange.new(-40,40); e1.Parent = ringAttachment; table.insert(emitters, e1)
            local e2 = Instance.new("ParticleEmitter"); e2.Name = "ParticleEmitter2"; for k,v in pairs(props) do e2[k]=v end; e2.Size = sizeSmall; e2.Squash = squashLight; e2.Texture = "https://assetgame.roblox.com/asset/?id=12713358087&assetName=crescent"; e2.Transparency = transQuick; e2.Color = purplePink; e2.RotSpeed = NumberRange.new(-600,600); e2.Parent = ringAttachment; table.insert(emitters, e2)
            local e3 = Instance.new("ParticleEmitter"); e3.Name = "ParticleEmitter3"; for k,v in pairs(props) do e3[k]=v end; e3.Size = sizeSmall; e3.Squash = squashHeavy; e3.Texture = "rbxassetid://7216849325"; e3.Transparency = transMid; e3.Color = purple_gradient(true); e3.RotSpeed = NumberRange.new(-30,30); e3.Parent = ringAttachment; table.insert(emitters, e3)
        elseif aura_type == "Earthquake" then
            local transparency1 = NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.5,0.863),NumberSequenceKeypoint.new(1,1)})
            local transparency2 = NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.5,0.225),NumberSequenceKeypoint.new(1,1)})
            local offsets = { CFrame.new(2.9,0.42,0.65,1,0,0,0,0,-1,0,1,0), CFrame.new(0.91,0.42,-2.98,1,0,0,0,0,-1,0,1,0), CFrame.new(0.84,0.06,2.57,0,0,1,1,0,0,0,1,0), CFrame.new(2.67,-0.84,-1.51,0,0,1,1,0,0,0,1,0), CFrame.new(-1.63,1.88,2.09,0,0,1,1,0,0,0,1,0), CFrame.new(-1.68,-0.18,-2.84,0,0,1,1,0,0,0,1,0), CFrame.new(-3.29,0.2,0.32,0,0,1,1,0,0,0,1,0), CFrame.new(-0.87,-0.53,1.34,0,0,1,1,0,0,0,1,0), CFrame.new(-3.21,0.91,-2.04,0,0,1,1,0,0,0,1,0) }
            local wing = {}
            for i, offset in ipairs(offsets) do
                local wa = Instance.new("Attachment"); wa.Name = "ParticleAttachment"..i; wa.Parent = parent_part; wa.CFrame = offset; wa.Axis = Vector3.new(1,0,0); wa.SecondaryAxis = Vector3.new(0,0,1)
                local e1 = Instance.new("ParticleEmitter"); e1.Name = "ParticleEmitter1"; e1.Parent = wa; e1.Brightness = 10; e1.Size = NumberSequence.new(1); e1.Squash = NumberSequence.new(0); e1.LockedToPart = true; e1.Color = purple_gradient(); e1.LightEmission = 1; e1.LightInfluence = 0.65; e1.Orientation = Enum.ParticleOrientation.FacingCamera; e1.EmissionDirection = Enum.NormalId.Top; e1.Lifetime = NumberRange.new(1); e1.Rate = 5; e1.Speed = NumberRange.new(0.001); e1.SpreadAngle = Vector2.new(0.1,0.1); e1.Texture = "rbxassetid://9922864240"; e1.Transparency = transparency1; table.insert(emitters, e1)
                local e2 = Instance.new("ParticleEmitter"); e2.Name = "ParticleEmitter2"; e2.Parent = wa; e2.Brightness = 3; e2.Size = NumberSequence.new(0.75); e2.Squash = NumberSequence.new(0); e2.LockedToPart = true; e2.Color = purple_pink_gradient(); e2.LightEmission = 1; e2.LightInfluence = 0; e2.Orientation = Enum.ParticleOrientation.FacingCamera; e2.EmissionDirection = Enum.NormalId.Top; e2.Lifetime = NumberRange.new(1); e2.Rate = 5; e2.Speed = NumberRange.new(0.001); e2.SpreadAngle = Vector2.new(0.1,0.1); e2.Texture = "rbxassetid://16444981264"; e2.Transparency = transparency2; table.insert(emitters, e2)
                table.insert(extra_attachments, wa); wing[i] = wa
            end
            local textures = {
                { "rbxassetid://15687629443", 0.5, -2, NumberSequence.new({NumberSequenceKeypoint.new(0,0.3),NumberSequenceKeypoint.new(0.018,0.3),NumberSequenceKeypoint.new(0.019,0),NumberSequenceKeypoint.new(0.991,0),NumberSequenceKeypoint.new(0.992,0.3),NumberSequenceKeypoint.new(1,0.3)}), 0.15, 0.15 },
                { "rbxassetid://15687532616", 0.5, -0.8, NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.018,1),NumberSequenceKeypoint.new(0.019,0),NumberSequenceKeypoint.new(0.798,0),NumberSequenceKeypoint.new(0.847,0.546),NumberSequenceKeypoint.new(1,1)}), 0.3, 0.15 },
                { "rbxassetid://16726908900", 1, -0.8, NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.018,1),NumberSequenceKeypoint.new(0.019,0.2),NumberSequenceKeypoint.new(0.798,0.2),NumberSequenceKeypoint.new(0.847,0.546),NumberSequenceKeypoint.new(1,1)}), 0.25, 0.25 },
                { "rbxassetid://623219622", 0.5, -0.8, NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.018,1),NumberSequenceKeypoint.new(0.019,0.2),NumberSequenceKeypoint.new(0.798,0.2),NumberSequenceKeypoint.new(0.847,0.546),NumberSequenceKeypoint.new(1,1)}), 0.25, 0.25 }
            }
            for _, pair in ipairs({ {wing[2],wing[4]},{wing[4],wing[1]},{wing[1],wing[3]},{wing[3],wing[8]},{wing[3],wing[5]},{wing[5],wing[7]},{wing[7],wing[9]},{wing[7],wing[6]} }) do
                for i = 1, 4 do local sel = textures[i]; local beam = Instance.new("Beam"); beam.Parent = parent_part; beam.Attachment0 = pair[1]; beam.Attachment1 = pair[2]; beam.FaceCamera = true; beam.Segments = 10; beam.Brightness = 6; beam.Color = purple_gradient(); beam.LightEmission = 1; beam.LightInfluence = 0; beam.Texture = sel[1]; beam.TextureLength = sel[2]; beam.TextureSpeed = sel[3]; beam.Transparency = sel[4]; beam.Width0 = sel[5]; beam.Width1 = sel[6]; table.insert(emitters, beam) end
            end
        elseif aura_type == "Halo" then
            local head = parent_part:FindFirstChild("Head"); if not head then return emitters, extra_attachments end
            local halo = Instance.new("Attachment"); halo.Name = "CustomAttachment"; halo.CFrame = CFrame.new(-0.05,0.933012962,0.25881958,0.965931654,-0.249973103,0.0670034066,0.258797228,0.933025956,-0.249973089,-2.9373914e-05,0.258797228,0.965931654); halo.Axis = Vector3.new(0.9659316539764404,0.25879722833633423,-0.000029373914003372192); halo.SecondaryAxis = Vector3.new(-0.2499731034040451,0.9330259561538696,0.25879722833633423); halo.Parent = head
            table.insert(extra_attachments, halo)
            local e1 = Instance.new("ParticleEmitter"); e1.Name = "ParticleEmitter1"; e1.Brightness = 3; e1.Color = purple_gradient(); e1.LightEmission = 1; e1.LightInfluence = 0; e1.Orientation = Enum.ParticleOrientation.VelocityPerpendicular; e1.Size = NumberSequence.new({NumberSequenceKeypoint.new(0,2.5),NumberSequenceKeypoint.new(1,3)}); e1.Squash = NumberSequence.new(0); e1.Texture = "rbxassetid://8819682608"; e1.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.2,0),NumberSequenceKeypoint.new(0.8,0),NumberSequenceKeypoint.new(1,1)}); e1.EmissionDirection = Enum.NormalId.Top; e1.Lifetime = NumberRange.new(1,1); e1.Rate = 7; e1.Rotation = NumberRange.new(0,360); e1.RotSpeed = NumberRange.new(-400,400); e1.Speed = NumberRange.new(0.001); e1.SpreadAngle = Vector2.new(5,5); e1.Shape = Enum.ParticleEmitterShape.Box; e1.LockedToPart = true; e1.Parent = halo; table.insert(emitters, e1)
            local e2 = Instance.new("ParticleEmitter"); e2.Name = "ParticleEmitter2"; e2.Brightness = 3; e2.Color = purple_pink_gradient(); e2.LightEmission = 1; e2.Orientation = Enum.ParticleOrientation.VelocityPerpendicular; e2.Size = NumberSequence.new({NumberSequenceKeypoint.new(0,2),NumberSequenceKeypoint.new(1,3)}); e2.Squash = NumberSequence.new(0); e2.Texture = "rbxassetid://8819682608"; e2.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.2,0),NumberSequenceKeypoint.new(0.8,0),NumberSequenceKeypoint.new(1,1)}); e2.EmissionDirection = Enum.NormalId.Top; e2.Lifetime = NumberRange.new(1,1); e2.Rate = 7; e2.Rotation = NumberRange.new(0,360); e2.RotSpeed = NumberRange.new(-400,400); e2.Speed = NumberRange.new(0.001); e2.SpreadAngle = Vector2.new(5,5); e2.Shape = Enum.ParticleEmitterShape.Box; e2.LockedToPart = true; e2.Parent = halo; table.insert(emitters, e2)
        elseif aura_type == "Saturn Ring" then
            local a1 = Instance.new("Attachment"); a1.Name = "ParticleAttachment1"; a1.CFrame = CFrame.new(2,0.5,1) * CFrame.fromMatrix(Vector3.new(),Vector3.new(0.965929627,0,0.258804798),Vector3.new(0,1,0),Vector3.new(-0.258804798,0,0.965929627)); a1.Axis = Vector3.new(0.9659296274185181,0,0.2588047981262207); a1.SecondaryAxis = Vector3.new(0,1,0); a1.Parent = parent_part; table.insert(extra_attachments, a1)
            local e1 = Instance.new("ParticleEmitter"); e1.Name = "ParticleEmitter1"; e1.Brightness = 3; e1.Color = purple_gradient(); e1.LightEmission = 1; e1.LightInfluence = 0; e1.Orientation = Enum.ParticleOrientation.VelocityPerpendicular; e1.Size = NumberSequence.new({NumberSequenceKeypoint.new(0,2.75),NumberSequenceKeypoint.new(1,3.5)}); e1.Squash = NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(1,0)}); e1.Texture = "http://www.roblox.com/asset/?id=13267054240"; e1.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,0.944444),NumberSequenceKeypoint.new(0.5,0.2),NumberSequenceKeypoint.new(0.8,0.8),NumberSequenceKeypoint.new(1,1)}); e1.LockedToPart = true; e1.EmissionDirection = Enum.NormalId.Front; e1.Lifetime = NumberRange.new(1,1); e1.Rate = 4; e1.Rotation = NumberRange.new(-15,-15); e1.Speed = NumberRange.new(0.05,0.05); e1.Parent = a1; table.insert(emitters, e1)
            local a2 = Instance.new("Attachment"); a2.Name = "ParticleAttachment2"; a2.CFrame = CFrame.new(-2,0.5,1) * CFrame.fromMatrix(Vector3.new(),Vector3.new(0.965929627,0,-0.258804798),Vector3.new(0,1,0),Vector3.new(0.258804798,0,0.965929627)); a2.Axis = Vector3.new(0.9659296274185181,0,-0.2588047981262207); a2.SecondaryAxis = Vector3.new(0,1,0); a2.Parent = parent_part; table.insert(extra_attachments, a2)
            local e2 = Instance.new("ParticleEmitter"); e2.Name = "ParticleEmitter2"; e2.Brightness = 3; e2.Color = purple_gradient(true); e2.LightEmission = 1; e2.LightInfluence = 0; e2.Orientation = Enum.ParticleOrientation.VelocityPerpendicular; e2.Size = NumberSequence.new({NumberSequenceKeypoint.new(0,2.75),NumberSequenceKeypoint.new(1,3.5)}); e2.Squash = NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(1,0)}); e2.Texture = "http://www.roblox.com/asset/?id=13267054240"; e2.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,0.944444),NumberSequenceKeypoint.new(0.5,0.2),NumberSequenceKeypoint.new(0.8,0.8),NumberSequenceKeypoint.new(1,1)}); e2.LockedToPart = true; e2.EmissionDirection = Enum.NormalId.Back; e2.Lifetime = NumberRange.new(1,1); e2.Rate = 4; e2.Rotation = NumberRange.new(-15,-15); e2.Speed = NumberRange.new(0.05,0.05); e2.Parent = a2; table.insert(emitters, e2)
        end
        return emitters, extra_attachments
    end
    local cache = {}
    local function destroy_cache(c) if not c then return end; if c.attachment then c.attachment:Destroy() end; if c.attachments then for _, att in ipairs(c.attachments) do if att and att.Parent then att:Destroy() end end end; if c.emitters then for _, em in ipairs(c.emitters) do if em and em.Parent then em:Destroy() end end end end
    local function cleanup_all() for _, c in pairs(cache) do destroy_cache(c) end cache = {} end
    local function update_aura()
        local char = LP.Character; if not char then cleanup_all(); return end
        local types = {}; for n, e in pairs(M.auras) do if e then table.insert(types, n) end end
        local to_remove = {}; for ct in pairs(cache) do local found = false; for _, t in ipairs(types) do if ct == t then found = true break end end; if not found then table.insert(to_remove, ct) end end
        for _, tr in ipairs(to_remove) do destroy_cache(cache[tr]); cache[tr] = nil end
        for _, ct in ipairs(types) do
            local target_part
            if ct == "Angel Wings" then target_part = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") else target_part = char:FindFirstChild("LowerTorso") or char:FindFirstChild("Torso") or char:FindFirstChild("HumanoidRootPart") end
            if ct == "Halo" then target_part = char:FindFirstChild("Head") end
            if target_part then
                if not cache[ct] then
                    local att = Instance.new("Attachment"); if ct == "Angel Wings" then att.Position = Vector3.new(0,0.5,0) end; att.Parent = target_part
                    local emitters, extras = create_aura_effect(ct, att, target_part)
                    cache[ct] = { attachment=att, emitters=emitters, attachments=extras or {} }
                else
                    local c = cache[ct]
                    if c.attachment and c.attachment.Parent ~= target_part then c.attachment.Parent = target_part; if c.attachments then for _, att in ipairs(c.attachments) do if att then att.Parent = target_part end end end end
                    if c.emitters then for _, em in ipairs(c.emitters) do if em then pcall(function() em.Enabled = true end) end end end
                end
            end
        end
    end
    RunService.RenderStepped:Connect(function() if not M.enabled then return end; update_aura() end)
    LP.CharacterAdded:Connect(function() task.wait(0.5); cleanup_all() end)
    function M.setEnabled(v) M.enabled = v and true or false; if not M.enabled then cleanup_all() end end
    function M.setAura(name, v) if M.auras[name] == nil then return end; M.auras[name] = v and true or false; if not M.enabled then return end; if not v then local c = cache[name]; if c then destroy_cache(c); cache[name] = nil end end end
    function M.setColor(c) M.color = c; if M.enabled then cleanup_all() end end
    function M.cleanupAll() cleanup_all() end
    return M
end)()

--self material
local SelfMaterial = (function()
    local M = { enabled = false, color = DARK_PURPLE }
    local saved = {}
    local function restore() for p, d in pairs(saved) do if p and p.Parent then pcall(function() p.Material = d.Material; p.Color = d.Color end) end end table.clear(saved) end
    local function apply()
        local char = LP.Character; if not char then return end
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
                if not p:FindFirstAncestorOfClass("Tool") then if not saved[p] then saved[p] = { Material = p.Material, Color = p.Color } end; p.Material = Enum.Material.ForceField; p.Color = M.color end
            end
        end
    end
    RunService.Heartbeat:Connect(function() if not M.enabled then return end; local char = LP.Character; if not char then if next(saved) then restore() end return end; apply() end)
    LP.CharacterAdded:Connect(function() restore() end)
    function M.setEnabled(v) M.enabled = v and true or false; if not M.enabled then restore() end end
    function M.setColor(c) M.color = c end
    function M.restoreAll() restore() end
    return M
end)()

--self tool material
local SelfToolMaterial = (function()
    local M = { enabled = false, color = DARK_PURPLE }
    local saved = {}
    local function restore() for p, d in pairs(saved) do if p and p.Parent then pcall(function() p.Material = d.Material; p.Color = d.Color end) end end table.clear(saved) end
    local function applyTool(tool) if not tool or not tool:IsA("Tool") then return end; for _, p in ipairs(tool:GetDescendants()) do if p:IsA("BasePart") then if not saved[p] then saved[p] = { Material = p.Material, Color = p.Color } end; p.Material = Enum.Material.ForceField; p.Color = M.color end end end
    local function apply() local char = LP.Character; if char then for _, t in ipairs(char:GetDescendants()) do if t:IsA("Tool") then applyTool(t) end end end; local bp = LP:FindFirstChildOfClass("Backpack"); if bp then for _, t in ipairs(bp:GetChildren()) do if t:IsA("Tool") then applyTool(t) end end end end
    RunService.Heartbeat:Connect(function() if not M.enabled then return end; apply() end)
    LP.CharacterAdded:Connect(function() restore() end)
    function M.setEnabled(v) M.enabled = v and true or false; if not M.enabled then restore() end end
    function M.setColor(c) M.color = c end
    function M.restoreAll() restore() end
    return M
end)()

--bullet tracer
local BulletTracer = (function()
    local M = { enabled=false, active={} }
    local S = { Width=1, Duration=3, Fade=false, FadeDuration=1.5, Color=DARK_PURPLE, Color2=DARK_PURPLE, Texture="electro", LightEmission=10, LocalOnly=true, MaxDistFromMe=15, BeamName="gb", Rainbow=false, RainbowSpeed=1 }
    local Textures = { electro="rbxassetid://139193109954329", cool="rbxassetid://116848240236550", cum="rbxassetid://88263664141635", none="" }
    local function mkPart(pos) local p = Instance.new("Part"); p.Anchored, p.CanCollide, p.CanQuery, p.CanTouch = true, false, false, false; p.Transparency = 1; p.Size = Vector3.zero; p.CFrame = CFrame.new(pos); p.Parent = Workspace; return p end
    local function isMine(pos) if not S.LocalOnly then return true end; local h = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart"); if not h then return false end; return (h.Position - pos).Magnitude <= S.MaxDistFromMe end
    local function spawnTracer(a, b)
        local p0, p1 = mkPart(a), mkPart(b); local a0, a1 = Instance.new("Attachment", p0), Instance.new("Attachment", p1)
        local beam = Instance.new("Beam"); beam.Attachment0, beam.Attachment1 = a0, a1; beam.Width0, beam.Width1 = S.Width, S.Width; beam.FaceCamera = true; beam.LightEmission = S.LightEmission; beam.Transparency = NumberSequence.new(0); beam.Texture = Textures[S.Texture] or Textures.electro; beam.TextureMode = Enum.TextureMode.Wrap; beam.TextureLength = 10; beam.ZOffset = -1
        if S.Rainbow then local t = tick() * S.RainbowSpeed; beam.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromHSV(t%1,1,1)), ColorSequenceKeypoint.new(1, Color3.fromHSV((t+0.3)%1,1,1)) }) else beam.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, S.Color), ColorSequenceKeypoint.new(1, S.Color2) }) end
        beam.Parent = p0; M.active[#M.active + 1] = { p0, p1, beam, tick(), false }
    end
    local function handle(beam)
        if not M.enabled or not beam or not beam.Parent then return end; if beam.Name ~= S.BeamName then return end
        local ray = beam.Parent; local a = ray:IsA("BasePart") and ray.Position or (ray.PrimaryPart and ray.PrimaryPart.Position); if not a or not isMine(a) then return end
        local b; if beam.Attachment1 then b = beam.Attachment1.WorldCFrame.Position elseif beam.Attachment0 then b = beam.Attachment0.WorldCFrame.Position elseif ray:IsA("BasePart") then b = a + ray.CFrame.LookVector * 200 else return end
        spawnTracer(a, b); pcall(function() beam:Destroy() end)
    end
    local hooked; local function install() if hooked then return end; hooked = Workspace.DescendantAdded:Connect(function(d) if d:IsA("Beam") and d.Name == S.BeamName then task.defer(handle, d) end end) end
    RunService.RenderStepped:Connect(function()
        local now = tick()
        for i = #M.active, 1, -1 do
            local e = M.active[i]; if now - e[4] <= S.Duration then continue end
            if S.Fade and not e[5] then e[5] = true; local t0 = now; local c
                c = RunService.Heartbeat:Connect(function() local t = (tick() - t0) / S.FadeDuration; if t >= 1 then e[1]:Destroy(); e[2]:Destroy(); table.remove(M.active, i); c:Disconnect(); return end; e[3].Transparency = NumberSequence.new(TweenService:GetValue(t, Enum.EasingStyle.Quad, Enum.EasingDirection.In)) end)
            elseif not S.Fade then e[1]:Destroy(); e[2]:Destroy(); table.remove(M.active, i) end
        end
    end)
    function M.setEnabled(v) M.enabled = v and true or false; if M.enabled then install() end end
    function M.setColor(c) S.Color = c end
    function M.setColor2(c) S.Color2 = c end
    function M.setWidth(v) S.Width = tonumber(v) or S.Width end
    function M.setDuration(v) S.Duration = tonumber(v) or S.Duration end
    function M.setTexture(v) S.Texture = tostring(v):lower() end
    function M.setRainbow(v) S.Rainbow = v and true or false end
    return M
end)()

--esp
local ESP = (function()
    local function cloneRef(v)
        if type(cloneref) == "function" then
            local ok, res = pcall(cloneref, v)
            if ok then return res end
        end
        return v
    end

    local function projectBox(camera, minX, minY, minZ, maxX, maxY, maxZ)
        local sx0, sy0 = math.huge, math.huge
        local sx1, sy1 = -math.huge, -math.huge
        local anyOn = false
        local sp, on

        sp, on = camera:WorldToViewportPoint(Vector3.new(minX, minY, minZ))
        if on then anyOn = true; if sp.X < sx0 then sx0 = sp.X end; if sp.Y < sy0 then sy0 = sp.Y end; if sp.X > sx1 then sx1 = sp.X end; if sp.Y > sy1 then sy1 = sp.Y end end
        sp, on = camera:WorldToViewportPoint(Vector3.new(minX, minY, maxZ))
        if on then anyOn = true; if sp.X < sx0 then sx0 = sp.X end; if sp.Y < sy0 then sy0 = sp.Y end; if sp.X > sx1 then sx1 = sp.X end; if sp.Y > sy1 then sy1 = sp.Y end end
        sp, on = camera:WorldToViewportPoint(Vector3.new(minX, maxY, minZ))
        if on then anyOn = true; if sp.X < sx0 then sx0 = sp.X end; if sp.Y < sy0 then sy0 = sp.Y end; if sp.X > sx1 then sx1 = sp.X end; if sp.Y > sy1 then sy1 = sp.Y end end
        sp, on = camera:WorldToViewportPoint(Vector3.new(minX, maxY, maxZ))
        if on then anyOn = true; if sp.X < sx0 then sx0 = sp.X end; if sp.Y < sy0 then sy0 = sp.Y end; if sp.X > sx1 then sx1 = sp.X end; if sp.Y > sy1 then sy1 = sp.Y end end
        sp, on = camera:WorldToViewportPoint(Vector3.new(maxX, minY, minZ))
        if on then anyOn = true; if sp.X < sx0 then sx0 = sp.X end; if sp.Y < sy0 then sy0 = sp.Y end; if sp.X > sx1 then sx1 = sp.X end; if sp.Y > sy1 then sy1 = sp.Y end end
        sp, on = camera:WorldToViewportPoint(Vector3.new(maxX, minY, maxZ))
        if on then anyOn = true; if sp.X < sx0 then sx0 = sp.X end; if sp.Y < sy0 then sy0 = sp.Y end; if sp.X > sx1 then sx1 = sp.X end; if sp.Y > sy1 then sy1 = sp.Y end end
        sp, on = camera:WorldToViewportPoint(Vector3.new(maxX, maxY, minZ))
        if on then anyOn = true; if sp.X < sx0 then sx0 = sp.X end; if sp.Y < sy0 then sy0 = sp.Y end; if sp.X > sx1 then sx1 = sp.X end; if sp.Y > sy1 then sy1 = sp.Y end end
        sp, on = camera:WorldToViewportPoint(Vector3.new(maxX, maxY, maxZ))
        if on then anyOn = true; if sp.X < sx0 then sx0 = sp.X end; if sp.Y < sy0 then sy0 = sp.Y end; if sp.X > sx1 then sx1 = sp.X end; if sp.Y > sy1 then sy1 = sp.Y end end

        if not anyOn then return nil end
        return sx0, sy0, sx1 - sx0, sy1 - sy0
    end

    local ESPPlayers   = cloneRef(game:GetService("Players"))
    local ESPRun       = cloneRef(game:GetService("RunService"))
    local ESPWorkspace = cloneRef(game:GetService("Workspace"))
    local ESPLocal     = ESPPlayers.LocalPlayer

    local FONT_URL = "https://github.com/i77lhm/storage/raw/refs/heads/main/fonts/fs-tahoma-8px.ttf"

    local esp = {
        Classes       = {},
        Objects       = {},
        PlayerObjects = {},
        PlayerConns   = {},
        Connections   = {},
        cachedFlags   = {},
        FontSize      = 12,
        Font          = nil,
        UpdateRate    = 0.05,
        FrameInterval = 0,
        MaxDistance   = 600,
        Now           = 0,
        Revision      = 1,

        Bones = {
            R15 = {
                {"Head","UpperTorso"},{"UpperTorso","LowerTorso"},
                {"UpperTorso","LeftUpperArm"},{"LeftUpperArm","LeftLowerArm"},{"LeftLowerArm","LeftHand"},
                {"UpperTorso","RightUpperArm"},{"RightUpperArm","RightLowerArm"},{"RightLowerArm","RightHand"},
                {"LowerTorso","LeftUpperLeg"},{"LeftUpperLeg","LeftLowerLeg"},{"LeftLowerLeg","LeftFoot"},
                {"LowerTorso","RightUpperLeg"},{"RightUpperLeg","RightLowerLeg"},{"RightLowerLeg","RightFoot"},
            },
            R6 = {
                {"Head","Torso"},
                {"Torso","Left Arm"},{"Left Arm","Left Forearm"},{"Left Forearm","Left Hand"},
                {"Torso","Right Arm"},{"Right Arm","Right Forearm"},{"Right Forearm","Right Hand"},
                {"Torso","Left Leg"},{"Left Leg","Left Foot"},
                {"Torso","Right Leg"},{"Right Leg","Right Foot"},
            },
        },

        Configuration = {
            Enabled = false,

            TeamCheck = {
                Enabled       = false,
                UseTeamColors = false,
            },

            Box = {
                Style = "Dynamic",
                Type  = "Full",

                Fill = {
                    Enabled      = false,
                    Color        = Color3.fromRGB(80, 15, 120),
                    Transparency = { 0.3, 0.8 },
                    Gradient = {
                        Enabled  = false,
                        Rotation = -90,
                        Color    = {
                            Color3.fromRGB(80, 15, 120),
                            Color3.fromRGB(140, 60, 200),
                        },
                    },
                },

                Outline = {
                    Enabled      = true,
                    Color        = Color3.fromRGB(80, 15, 120),
                    Thickness    = 1,
                    CornerLength = 12,
                },

                Glow = {
                    Enabled      = false,
                    Image        = "rbxassetid://90231585382483",
                    Transparency = 0,
                    Color        = Color3.fromRGB(80, 15, 120),
                    Gradient = {
                        Enabled  = false,
                        Rotation = 0,
                        Color    = {
                            Color3.fromRGB(80, 15, 120),
                            Color3.fromRGB(177, 156, 255),
                        },
                    },
                },

                GetStyle = function(Type, cachedParts, camera, model)
                    Type = Type or "Dynamic"
                    if not camera then return nil, nil end

                    local min_x, min_y, min_z = math.huge, math.huge, math.huge
                    local max_x, max_y, max_z = -math.huge, -math.huge, -math.huge

                    if Type == "Static" then
                        for i = 1, #cachedParts do
                            local part = cachedParts[i]
                            if part.Name == "HumanoidRootPart" and part.Parent then
                                local p, s = part.Position, part.Size
                                local hx, hy, hz = s.X * 0.5, s.Y * 0.5, s.Z * 0.5
                                min_x, max_x = p.X - hx, p.X + hx
                                min_y, max_y = p.Y - hy, p.Y + hy
                                min_z, max_z = p.Z - hz, p.Z + hz
                                break
                            end
                        end
                    elseif model then
                        local cf, size = model:GetBoundingBox()
                        local center, half = cf.Position, size * 0.5
                        min_x, max_x = center.X - half.X, center.X + half.X
                        min_y, max_y = center.Y - half.Y, center.Y + half.Y
                        min_z, max_z = center.Z - half.Z, center.Z + half.Z
                    else
                        for i = 1, #cachedParts do
                            local part = cachedParts[i]
                            if part.Parent then
                                local p, s = part.Position, part.Size
                                local hx, hy, hz = s.X * 0.5, s.Y * 0.5, s.Z * 0.5
                                local ax, ay, az = p.X - hx, p.Y - hy, p.Z - hz
                                local bx, by, bz = p.X + hx, p.Y + hy, p.Z + hz
                                if ax < min_x then min_x = ax end
                                if ay < min_y then min_y = ay end
                                if az < min_z then min_z = az end
                                if bx > max_x then max_x = bx end
                                if by > max_y then max_y = by end
                                if bz > max_z then max_z = bz end
                            end
                        end
                    end

                    if max_x == -math.huge then return nil, nil end

                    local x, y, w, h = projectBox(camera, min_x, min_y, min_z, max_x, max_y, max_z)
                    if not x then return nil, nil end
                    return Vector2.new(x, y), Vector2.new(w, h)
                end,
            },

            HealthBar = {
                Enabled   = false,
                Position  = "Left",
                Animated  = false,
                AnimSpeed = 1,

                Color = {
                    High   = Color3.fromRGB(131, 245, 78),
                    Medium = Color3.fromRGB(255, 255, 0),
                    Low    = Color3.fromRGB(252, 71, 77),
                },

                GetHealth = function(humanoid)
                    if not humanoid or humanoid.MaxHealth == 0 then return 1 end
                    return math.clamp(humanoid.Health / humanoid.MaxHealth, 0, 1)
                end,

                Text = {
                    Enabled      = false,
                    Color        = Color3.fromRGB(255, 255, 255),
                    Transparency = 0,

                    GetText = function(humanoid)
                        if not humanoid then return "0", false end
                        return tostring(math.floor(humanoid.Health)), humanoid.Health ~= humanoid.MaxHealth
                    end,
                },
            },

            Name = {
                Enabled      = false,
                Color        = Color3.fromRGB(255, 255, 255),
                Transparency = 0,
            },

            Distance = {
                Enabled      = false,
                Color        = Color3.fromRGB(235, 235, 235),
                Transparency = 0,
                Format       = function(d) return string.format("%dst", d) end,
            },

            Tool = {
                Enabled      = false,
                Color        = Color3.fromRGB(235, 235, 235),
                Transparency = 0,
                NoToolText   = "none",
            },

            Flags = {
                Enabled = false,
                Offset  = 4,
            },
        },
    }

    local gui = Instance.new("ScreenGui")
    gui.Name           = "nebula_esp"
    pcall(function() gui.ClipToDeviceSafeArea = false end)
    gui.IgnoreGuiInset = true
    gui.ResetOnSpawn   = false
    gui.DisplayOrder   = 90
    do
        local parent
        pcall(function()
            if type(gethui) == "function" then parent = gethui() end
        end)
        parent = parent or CoreGui or game:GetService("CoreGui")
        gui.Parent = parent
    end
    esp.Gui = gui

    local function loadFont()
        if esp.Font then return esp.Font end
        local ok, font = pcall(function()
            if type(isfile) ~= "function" or type(writefile) ~= "function" or type(getcustomasset) ~= "function" then
                error("missing filesystem api")
            end
            if not isfile("main.ttf") then
                writefile("main.ttf", game:HttpGet(FONT_URL))
            end
            local fontData = {
                name = "SmallestPixel7",
                faces = {
                    { name = "Regular", weight = 400, style = "normal", assetId = getcustomasset("main.ttf") },
                },
            }
            if not isfile("main_encoded.ttf") then
                writefile("main_encoded.ttf", game:GetService("HttpService"):JSONEncode(fontData))
            end
            return Font.new(getcustomasset("main_encoded.ttf"), Enum.FontWeight.Regular)
        end)
        if ok and font then
            esp.Font = font
            return font
        end
        local ok2, fallback = pcall(function()
            return Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular)
        end)
        if ok2 then esp.Font = fallback end
        return esp.Font
    end
    loadFont()

    local function makeLabel(parent)
        local lbl = Instance.new("TextLabel")
        lbl.BackgroundTransparency = 1
        lbl.TextColor3             = Color3.new(1, 1, 1)
        lbl.TextStrokeTransparency = 0
        lbl.TextStrokeColor3       = Color3.new(0, 0, 0)
        if esp.Font then lbl.FontFace = esp.Font end
        lbl.TextSize               = esp.FontSize
        lbl.Size                   = UDim2.new(0, 100, 0, esp.FontSize + 2)
        lbl.Parent                 = parent
        return lbl
    end

    local function makeFrame(parent, z, color, transparency)
        local f = Instance.new("Frame", parent)
        f.BackgroundColor3       = color
        f.BackgroundTransparency = transparency or 0
        f.BorderSizePixel        = 0
        f.ZIndex                 = z
        return f
    end

    local CORNER_DEFS = {
        { ax = 0, ay = 0 },
        { ax = 1, ay = 0 },
        { ax = 0, ay = 1 },
        { ax = 1, ay = 1 },
    }

    local function buildCorners(parent, thickness, length, color, shadowColor)
        local out = {}
        for _, d in ipairs(CORNER_DEFS) do
            local group = {
                ax = d.ax, ay = d.ay,
                sh = makeFrame(parent, 1, shadowColor),
                sv = makeFrame(parent, 1, shadowColor),
                ch = makeFrame(parent, 2, color),
                cv = makeFrame(parent, 2, color),
            }
            group.sh.AnchorPoint = Vector2.new(d.ax, d.ay)
            group.sv.AnchorPoint = Vector2.new(d.ax, d.ay)
            group.ch.AnchorPoint = Vector2.new(d.ax, d.ay)
            group.cv.AnchorPoint = Vector2.new(d.ax, d.ay)
            table.insert(out, group)
        end
        return out
    end

    local function layoutCorners(groups, thickness, length, color)
        local t  = thickness or 1
        local cl = length or 12
        for _, g in ipairs(groups) do
            local ox = g.ax == 0 and 0 or -cl
            local oy = g.ay == 0 and 0 or -cl
            g.sh.Size     = UDim2.new(0, cl + 1, 0, t + 2)
            g.sh.Position = UDim2.new(g.ax, ox - 1, g.ay, oy - 1)
            g.sv.Size     = UDim2.new(0, t + 2, 0, cl + 1)
            g.sv.Position = UDim2.new(g.ax, ox - 1, g.ay, oy - 1)
            g.ch.Size     = UDim2.new(0, cl, 0, t)
            g.ch.Position = UDim2.new(g.ax, ox, g.ay, oy)
            g.cv.Size     = UDim2.new(0, t, 0, cl)
            g.cv.Position = UDim2.new(g.ax, ox, g.ay, oy)
            g.ch.BackgroundColor3 = color
            g.cv.BackgroundColor3 = color
        end
    end

    function esp:Register(className, create, update, destroy, setVisible)
        if self.Classes[className] then error('class "' .. className .. '" already exists') end
        self.Classes[className] = {
            name        = className,
            create      = create,
            update      = update,
            destroy     = destroy,
            set_visible = setVisible,
        }
    end

    function esp:Create(className, instance)
        if self.Objects[instance] then return self.Objects[instance] end
        local class = self.Classes[className]
        if not class then error('no class "' .. className .. '"') end
        local obj = class.create(instance)
        if not obj then return nil end
        obj.__class = class
        setmetatable(obj, { __index = class })
        self.Objects[instance] = obj
        return obj
    end

    function esp:Touch()
        esp.Revision = esp.Revision + 1
    end

    function esp:SetMaxDistance(value)
        esp.MaxDistance = math.clamp(tonumber(value) or 600, 25, 5000)
    end

    function esp:SetFrameRate(fps)
        fps = math.clamp(tonumber(fps) or 60, 15, 240)
        esp.FrameInterval = (fps >= 240) and 0 or (1 / fps)
    end

    local function gradientSequence(colors, index)
        local seq = {}
        for i, c in ipairs(colors) do
            table.insert(seq, ColorSequenceKeypoint.new((i - 1) / math.max(#colors - 1, 1), c))
        end
        return ColorSequence.new(seq)
    end

    function esp:ImplementCharacterClass()
        esp:Register(
            "character",

            function(character)
                local cfg     = esp.Configuration
                local hbCfg   = cfg.HealthBar
                local boxCfg  = cfg.Box
                local fillCfg = boxCfg.Fill
                local outCfg  = boxCfg.Outline
                local glowCfg = boxCfg.Glow

                local cachedParts = {}
                for _, v in character:GetDescendants() do
                    if v:IsA("BasePart") then
                        cachedParts[#cachedParts + 1] = v
                    end
                end

                local partConns = {}
                partConns[1] = character.DescendantAdded:Connect(function(d)
                    if d:IsA("BasePart") then
                        cachedParts[#cachedParts + 1] = d
                    end
                end)
                partConns[2] = character.DescendantRemoving:Connect(function(d)
                    if d:IsA("BasePart") then
                        for i = #cachedParts, 1, -1 do
                            if cachedParts[i] == d then
                                table.remove(cachedParts, i)
                                break
                            end
                        end
                    end
                end)

                local cachedHumanoid = character:FindFirstChildWhichIsA("Humanoid")
                local cachedHead     = character:FindFirstChild("Head")

                local holder = Instance.new("Frame", esp.Gui)
                holder.Name                   = ""
                holder.BackgroundTransparency = 1
                holder.ClipsDescendants       = false
                holder.Visible                = false
                holder.ZIndex                 = 1

                local box = Instance.new("Frame", holder)
                box.Name            = ""
                box.Size            = UDim2.new(1, 0, 1, 0)
                box.BorderSizePixel = 0
                box.ZIndex          = 2
                box.BackgroundTransparency = 1

                local boxGradient = Instance.new("UIGradient", box)
                boxGradient.Color    = ColorSequence.new(fillCfg.Color)
                boxGradient.Rotation = 0

                local glow = Instance.new("ImageLabel", box)
                glow.Name                   = ""
                glow.Image                  = glowCfg.Image
                glow.BackgroundTransparency = 1
                glow.ImageTransparency      = glowCfg.Transparency
                glow.ImageColor3            = glowCfg.Color
                glow.Visible                = false
                glow.ZIndex                 = 1
                glow.Size                   = UDim2.new(1, 45, 1, 45)
                glow.Position               = UDim2.new(0, -23, 0, -23)
                glow.ScaleType              = Enum.ScaleType.Slice
                glow.SliceCenter            = Rect.new(21, 21, 79, 79)

                local glowGradient = Instance.new("UIGradient", glow)
                glowGradient.Color    = gradientSequence(glowCfg.Gradient.Color)
                glowGradient.Rotation = glowCfg.Gradient.Rotation
                glowGradient.Enabled  = glowCfg.Gradient.Enabled

                local boxOutline = Instance.new("UIStroke", box)
                boxOutline.Name         = "outline"
                boxOutline.Thickness    = outCfg.Thickness
                boxOutline.Color        = outCfg.Color
                boxOutline.LineJoinMode = Enum.LineJoinMode.Miter
                boxOutline.ZIndex       = 2
                boxOutline.Enabled      = false

                local boxBorder = Instance.new("UIStroke", box)
                boxBorder.Name         = "border"
                boxBorder.Color        = Color3.new(0, 0, 0)
                boxBorder.Thickness    = 3
                boxBorder.LineJoinMode = Enum.LineJoinMode.Miter
                boxBorder.ZIndex       = 1
                boxBorder.BorderOffset = UDim.new(0, -1)
                boxBorder.Enabled      = false

                local cornerFrames = buildCorners(holder, outCfg.Thickness, outCfg.CornerLength, outCfg.Color, Color3.new(0, 0, 0))
                for _, g in ipairs(cornerFrames) do
                    g.sh.Visible = false
                    g.sv.Visible = false
                    g.ch.Visible = false
                    g.cv.Visible = false
                end

                local hbHolder = Instance.new("Frame", holder)
                hbHolder.Name             = "HealthbarHolder"
                hbHolder.BackgroundColor3 = Color3.new(0, 0, 0)
                hbHolder.BorderSizePixel  = 0
                hbHolder.ZIndex           = 5
                hbHolder.Visible          = false

                local hbOutline = Instance.new("UIStroke", hbHolder)
                hbOutline.Color        = Color3.new(0, 0, 0)
                hbOutline.Thickness    = 1
                hbOutline.LineJoinMode = Enum.LineJoinMode.Round

                local hbFill = Instance.new("Frame", hbHolder)
                hbFill.Name             = "Fill"
                hbFill.BackgroundColor3 = Color3.new(1, 1, 1)
                hbFill.BorderSizePixel  = 0
                hbFill.AnchorPoint      = Vector2.new(0, 1)
                hbFill.ZIndex           = 6

                local hbGradient = Instance.new("UIGradient", hbFill)
                hbGradient.Rotation = 90
                hbGradient.Color    = ColorSequence.new({
                    ColorSequenceKeypoint.new(0,   hbCfg.Color.High),
                    ColorSequenceKeypoint.new(0.5, hbCfg.Color.Medium),
                    ColorSequenceKeypoint.new(1,   hbCfg.Color.Low),
                })

                local hbText = makeLabel(holder)
                hbText.Name             = "HealthText"
                hbText.TextColor3       = hbCfg.Text.Color
                hbText.TextTransparency = hbCfg.Text.Transparency
                hbText.TextSize         = esp.FontSize
                hbText.Size             = UDim2.new(0, 30, 0, esp.FontSize + 2)
                hbText.ZIndex           = 8
                hbText.Visible          = false

                local topContainer = Instance.new("Frame", holder)
                topContainer.Name                   = "TopLabels"
                topContainer.BackgroundTransparency = 1
                topContainer.Size                   = UDim2.new(1, 0, 0, 0)
                topContainer.Position               = UDim2.new(0, 0, 0, -3)
                topContainer.ZIndex                 = 4
                local topLayout = Instance.new("UIListLayout", topContainer)
                topLayout.FillDirection       = Enum.FillDirection.Vertical
                topLayout.VerticalAlignment   = Enum.VerticalAlignment.Bottom
                topLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
                topLayout.Padding             = UDim.new(0, 0)

                local nameLabel = makeLabel(topContainer)
                nameLabel.Name             = "NameLabel"
                nameLabel.TextXAlignment   = Enum.TextXAlignment.Center
                nameLabel.TextColor3       = cfg.Name.Color
                nameLabel.TextTransparency = cfg.Name.Transparency
                nameLabel.ZIndex           = 4
                nameLabel.Visible          = false

                local bottomContainer = Instance.new("Frame", holder)
                bottomContainer.Name                   = "BottomLabels"
                bottomContainer.BackgroundTransparency = 1
                bottomContainer.Size                   = UDim2.new(1, 0, 0, 0)
                bottomContainer.Position               = UDim2.new(0, 0, 1, 3)
                bottomContainer.ZIndex                 = 4
                local botLayout = Instance.new("UIListLayout", bottomContainer)
                botLayout.FillDirection       = Enum.FillDirection.Vertical
                botLayout.VerticalAlignment   = Enum.VerticalAlignment.Top
                botLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
                botLayout.Padding             = UDim.new(0, 0)

                local distLabel = makeLabel(bottomContainer)
                distLabel.Name             = "DistLabel"
                distLabel.TextXAlignment   = Enum.TextXAlignment.Center
                distLabel.TextColor3       = cfg.Distance.Color
                distLabel.TextTransparency = cfg.Distance.Transparency
                distLabel.ZIndex           = 4
                distLabel.Visible          = false

                local toolLabel = makeLabel(bottomContainer)
                toolLabel.Name             = "ToolLabel"
                toolLabel.TextXAlignment   = Enum.TextXAlignment.Center
                toolLabel.TextColor3       = cfg.Tool.Color
                toolLabel.TextTransparency = cfg.Tool.Transparency
                toolLabel.ZIndex           = 4
                toolLabel.Visible          = false

                local flagsContainer = Instance.new("Frame", holder)
                flagsContainer.Name                   = "Flags"
                flagsContainer.BackgroundTransparency = 1
                flagsContainer.Size                   = UDim2.new(0, 80, 1, 0)
                flagsContainer.Position               = UDim2.new(1, cfg.Flags.Offset, 0, 0)
                flagsContainer.ZIndex                 = 10
                flagsContainer.ClipsDescendants       = false
                flagsContainer.Visible                = false
                local flagLayout = Instance.new("UIListLayout", flagsContainer)
                flagLayout.FillDirection     = Enum.FillDirection.Vertical
                flagLayout.VerticalAlignment = Enum.VerticalAlignment.Top
                flagLayout.Padding           = UDim.new(0, 1)

                return {
                    model          = character,
                    player         = ESPPlayers:GetPlayerFromCharacter(character),
                    holder         = holder,
                    glow           = glow,
                    glowGradient   = glowGradient,
                    box            = box,
                    boxGradient    = boxGradient,
                    boxOutline     = boxOutline,
                    boxBorder      = boxBorder,
                    cornerFrames   = cornerFrames,
                    hbHolder       = hbHolder,
                    hbFill         = hbFill,
                    hbGradient     = hbGradient,
                    hbText         = hbText,
                    nameLabel      = nameLabel,
                    distLabel      = distLabel,
                    toolLabel      = toolLabel,
                    flagsContainer = flagsContainer,

                    cachedParts    = cachedParts,
                    partConns      = partConns,
                    cachedHumanoid = cachedHumanoid,
                    cachedHead     = cachedHead,

                    lastUpdate     = 0,
                    lastRevision   = 0,
                    lastTeamColor  = nil,
                    cachedFlags    = {},
                    lastHealth     = 1,
                    lastToolName   = "",
                    fontSize       = esp.FontSize,
                }
            end,

            function(character, obj)
                local cfg      = esp.Configuration
                local boxCfg   = cfg.Box
                local outCfg   = boxCfg.Outline
                local fillCfg  = boxCfg.Fill
                local glowCfg  = boxCfg.Glow
                local hbCfg    = cfg.HealthBar
                local teamCfg  = cfg.TeamCheck

                local now = esp.Now or os.clock()
                local fullUpdate = (now - obj.lastUpdate) >= esp.UpdateRate

                if not cfg.Enabled then
                    obj.holder.Visible = false
                    return false
                end

                local camera = ESPWorkspace.CurrentCamera
                if not camera then
                    obj.holder.Visible = false
                    return false
                end

                local humanoid = obj.cachedHumanoid
                local head     = obj.cachedHead

                if not head or not humanoid or humanoid.Health <= 0 then
                    return true
                end

                local player = obj.player
                if not player then
                    player = ESPPlayers:GetPlayerFromCharacter(obj.model)
                    obj.player = player
                end
                if teamCfg.Enabled and player and player ~= ESPLocal then
                    if ESPLocal.Team ~= nil and player.Team == ESPLocal.Team then
                        obj.holder.Visible = false
                        return false
                    end
                end

                local headPos = head.Position
                local camPos = camera.CFrame.Position
                local dx, dy, dz = headPos.X - camPos.X, headPos.Y - camPos.Y, headPos.Z - camPos.Z
                local maxDist = esp.MaxDistance
                if dx * dx + dy * dy + dz * dz > maxDist * maxDist then
                    if obj.holder.Visible then obj.holder.Visible = false end
                    return false
                end

                local _, onScreen = camera:WorldToViewportPoint(headPos)
                if not onScreen then
                    if obj.holder.Visible then obj.holder.Visible = false end
                    return false
                end

                local position, size = boxCfg.GetStyle(boxCfg.Style, obj.cachedParts, camera, obj.model)
                if not position or not size then
                    obj.holder.Visible = false
                    return false
                end

                local px, py = math.floor(position.X + 0.5), math.floor(position.Y + 0.5)
                local pw, ph = math.floor(size.X + 0.5), math.floor(size.Y + 0.5)
                if obj.lastX ~= px or obj.lastY ~= py or obj.lastW ~= pw or obj.lastH ~= ph then
                    obj.lastX, obj.lastY, obj.lastW, obj.lastH = px, py, pw, ph
                    obj.holder.Position = UDim2.new(0, px, 0, py)
                    obj.holder.Size     = UDim2.new(0, pw, 0, ph)
                end
                if not obj.holder.Visible then obj.holder.Visible = true end

                obj.glow.Visible = glowCfg.Enabled

                if fullUpdate then
                    obj.lastUpdate = now

                    local teamColor = nil
                    if teamCfg.UseTeamColors and player and player.Team then
                        teamColor = player.TeamColor.Color
                    end

                    local revision = esp.Revision
                    if obj.lastRevision ~= revision or obj.lastTeamColor ~= teamColor then
                        obj.lastRevision  = revision
                        obj.lastTeamColor = teamColor

                        if fillCfg.Enabled then
                            if fillCfg.Gradient.Enabled then
                                obj.box.BackgroundColor3 = Color3.new(1, 1, 1)
                                obj.boxGradient.Color = ColorSequence.new({
                                    ColorSequenceKeypoint.new(0, teamColor or fillCfg.Gradient.Color[1]),
                                    ColorSequenceKeypoint.new(1, fillCfg.Gradient.Color[2]),
                                })
                                obj.boxGradient.Rotation = fillCfg.Gradient.Rotation
                            else
                                local col = teamColor or fillCfg.Color
                                obj.box.BackgroundColor3  = col
                                obj.boxGradient.Color     = ColorSequence.new(col)
                                obj.boxGradient.Rotation  = 0
                            end
                            local tr = fillCfg.Transparency
                            if type(tr) == "table" then
                                obj.boxGradient.Transparency = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, tr[1]),
                                    NumberSequenceKeypoint.new(1, tr[2]),
                                })
                                obj.box.BackgroundTransparency = 0
                            else
                                obj.boxGradient.Transparency   = NumberSequence.new(0)
                                obj.box.BackgroundTransparency = tr
                            end
                        else
                            obj.box.BackgroundTransparency = 1
                        end

                        local isFull    = outCfg.Enabled and boxCfg.Type == "Full"
                        local isCorners = outCfg.Enabled and boxCfg.Type == "Corners"
                        obj.boxOutline.Enabled = isFull
                        obj.boxBorder.Enabled  = isFull
                        obj.boxOutline.Color     = teamColor or outCfg.Color
                        obj.boxOutline.Thickness = outCfg.Thickness
                        layoutCorners(obj.cornerFrames, outCfg.Thickness, outCfg.CornerLength, teamColor or outCfg.Color)
                        for _, g in ipairs(obj.cornerFrames) do
                            g.sh.Visible = isCorners
                            g.sv.Visible = isCorners
                            g.ch.Visible = isCorners
                            g.cv.Visible = isCorners
                        end

                        obj.glow.Image             = glowCfg.Image
                        obj.glow.ImageTransparency = glowCfg.Transparency
                        obj.glow.ImageColor3       = glowCfg.Color
                        obj.glowGradient.Enabled   = glowCfg.Gradient.Enabled
                        if glowCfg.Gradient.Enabled then
                            obj.glowGradient.Color    = gradientSequence(glowCfg.Gradient.Color)
                            obj.glowGradient.Rotation = glowCfg.Gradient.Rotation
                        end

                        if not hbCfg.Animated then
                            obj.hbGradient.Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0,   hbCfg.Color.High),
                                ColorSequenceKeypoint.new(0.5, hbCfg.Color.Medium),
                                ColorSequenceKeypoint.new(1,   hbCfg.Color.Low),
                            })
                        end
                        obj.hbText.TextColor3       = hbCfg.Text.Color
                        obj.hbText.TextTransparency = hbCfg.Text.Transparency

                        obj.nameLabel.TextColor3       = cfg.Name.Color
                        obj.nameLabel.TextTransparency = cfg.Name.Transparency
                        obj.distLabel.TextColor3       = cfg.Distance.Color
                        obj.distLabel.TextTransparency = cfg.Distance.Transparency
                        obj.toolLabel.TextColor3       = cfg.Tool.Color
                        obj.toolLabel.TextTransparency = cfg.Tool.Transparency

                        if obj.fontSize ~= esp.FontSize then
                            obj.fontSize           = esp.FontSize
                            obj.nameLabel.TextSize = esp.FontSize
                            obj.distLabel.TextSize = esp.FontSize
                            obj.toolLabel.TextSize = esp.FontSize
                            obj.hbText.TextSize    = esp.FontSize
                            obj.nameLabel.Size     = UDim2.new(0, 100, 0, esp.FontSize + 2)
                            obj.distLabel.Size     = UDim2.new(0, 100, 0, esp.FontSize + 2)
                            obj.toolLabel.Size     = UDim2.new(0, 100, 0, esp.FontSize + 2)
                            for _, label in ipairs(obj.cachedFlags) do
                                label.TextSize = esp.FontSize
                                label.Size     = UDim2.new(1, 0, 0, esp.FontSize + 2)
                            end
                        end
                    end
                end

                if hbCfg.Enabled then
                    obj.hbHolder.Visible = true

                    local pct = hbCfg.GetHealth(humanoid)
                    local pos = hbCfg.Position
                    local gap = 4

                    if math.abs(pct - obj.lastHealth) > 0.01 or fullUpdate then
                        obj.lastHealth = pct

                        if pos == "Left" then
                            obj.hbHolder.AnchorPoint = Vector2.new(1, 0)
                            obj.hbHolder.Position    = UDim2.new(0, -gap, 0, -1)
                            obj.hbHolder.Size        = UDim2.new(0, 1, 1, 2)
                            obj.hbFill.AnchorPoint   = Vector2.new(0, 1)
                            obj.hbFill.Position      = UDim2.new(0, 0, 1, 0)
                            obj.hbFill.Size          = UDim2.new(1, 0, pct, 0)
                            obj.hbGradient.Rotation  = 90
                        elseif pos == "Right" then
                            obj.hbHolder.AnchorPoint = Vector2.new(0, 0)
                            obj.hbHolder.Position    = UDim2.new(1, gap, 0, -1)
                            obj.hbHolder.Size        = UDim2.new(0, 1, 1, 2)
                            obj.hbFill.AnchorPoint   = Vector2.new(0, 1)
                            obj.hbFill.Position      = UDim2.new(0, 0, 1, 0)
                            obj.hbFill.Size          = UDim2.new(1, 0, pct, 0)
                            obj.hbGradient.Rotation  = 90
                        elseif pos == "Top" then
                            obj.hbHolder.AnchorPoint = Vector2.new(0, 1)
                            obj.hbHolder.Position    = UDim2.new(0, 0, 0, -gap)
                            obj.hbHolder.Size        = UDim2.new(1, 0, 0, 4)
                            obj.hbFill.AnchorPoint   = Vector2.new(0, 0)
                            obj.hbFill.Position      = UDim2.new(0, 0, 0, 0)
                            obj.hbFill.Size          = UDim2.new(pct, 0, 1, 0)
                            obj.hbGradient.Rotation  = 0
                        elseif pos == "Bottom" then
                            obj.hbHolder.AnchorPoint = Vector2.new(0, 0)
                            obj.hbHolder.Position    = UDim2.new(0, 0, 1, gap)
                            obj.hbHolder.Size        = UDim2.new(1, 0, 0, 4)
                            obj.hbFill.AnchorPoint   = Vector2.new(0, 0)
                            obj.hbFill.Position      = UDim2.new(0, 0, 0, 0)
                            obj.hbFill.Size          = UDim2.new(pct, 0, 1, 0)
                            obj.hbGradient.Rotation  = 0
                        end

                        if hbCfg.Animated then
                            local hc1 = hbCfg.Color.High
                            local hc2 = hbCfg.Color.Medium
                            local hc3 = hbCfg.Color.Low
                            local spd = math.max(hbCfg.AnimSpeed or 1, 0.01)
                            local p   = (now * spd) % 3

                            local function sampleHealth(s)
                                s = s % 3
                                if s < 1 then     return hc1:Lerp(hc2, s)
                                elseif s < 2 then return hc2:Lerp(hc3, s - 1)
                                else              return hc3:Lerp(hc1, s - 2) end
                            end

                            obj.hbGradient.Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0,   sampleHealth(p)),
                                ColorSequenceKeypoint.new(0.5, sampleHealth(p + 1)),
                                ColorSequenceKeypoint.new(1,   sampleHealth(p + 2)),
                            })
                        end

                        if hbCfg.Text.Enabled then
                            local hpText, showText = hbCfg.Text.GetText(humanoid)
                            obj.hbText.Text    = hpText
                            obj.hbText.Visible = showText
                            if showText then
                                if pos == "Left" then
                                    obj.hbText.AnchorPoint    = Vector2.new(1, 0)
                                    obj.hbText.TextXAlignment = Enum.TextXAlignment.Right
                                    obj.hbText.Position       = UDim2.new(0, -2, 1 - pct, 0)
                                elseif pos == "Right" then
                                    obj.hbText.AnchorPoint    = Vector2.new(0, 0)
                                    obj.hbText.TextXAlignment = Enum.TextXAlignment.Left
                                    obj.hbText.Position       = UDim2.new(1, 2, 1 - pct, 0)
                                elseif pos == "Top" then
                                    obj.hbText.AnchorPoint    = Vector2.new(0, 1)
                                    obj.hbText.TextXAlignment = Enum.TextXAlignment.Left
                                    obj.hbText.Position       = UDim2.new(0, 2, 0, -2)
                                elseif pos == "Bottom" then
                                    obj.hbText.AnchorPoint    = Vector2.new(0, 0)
                                    obj.hbText.TextXAlignment = Enum.TextXAlignment.Left
                                    obj.hbText.Position       = UDim2.new(0, 2, 1, 2)
                                end
                            end
                        else
                            obj.hbText.Visible = false
                        end
                    end
                else
                    obj.hbHolder.Visible = false
                    obj.hbText.Visible   = false
                end

                if fullUpdate then
                    if cfg.Name.Enabled then
                        obj.nameLabel.Visible = true
                        if obj.nameLabel.Text ~= obj.model.Name then
                            obj.nameLabel.Text = obj.model.Name
                        end
                    else
                        obj.nameLabel.Visible = false
                    end

                    if cfg.Distance.Enabled then
                        obj.distLabel.Visible = true
                        local dist = math.round((camera.CFrame.Position - head.Position).Magnitude)
                        local text = cfg.Distance.Format(dist)
                        if obj.distLabel.Text ~= text then
                            obj.distLabel.Text = text
                        end
                    else
                        obj.distLabel.Visible = false
                    end

                    if cfg.Tool.Enabled then
                        local tool     = obj.model:FindFirstChildWhichIsA("Tool")
                        local toolName = tool and tool.Name or cfg.Tool.NoToolText
                        if toolName ~= obj.lastToolName then
                            obj.lastToolName   = toolName
                            obj.toolLabel.Text = toolName
                        end
                        obj.toolLabel.Visible = true
                    else
                        obj.toolLabel.Visible = false
                    end

                    if cfg.Flags.Enabled then
                        obj.flagsContainer.Visible  = true
                        obj.flagsContainer.Size     = UDim2.new(0, 80, 1, 0)
                        obj.flagsContainer.Position = UDim2.new(1, cfg.Flags.Offset, 0, 0)

                        local flags = {}

                        local state     = humanoid:GetState()
                        local stateStr  = tostring(state)
                        local stateName = stateStr:match("HumanoidStateType%.(.+)$")
                        if stateName and stateName ~= "Running" and stateName ~= "None" then
                            table.insert(flags, { text = stateName, color = Color3.fromRGB(255, 220, 80) })
                        end

                        local rootPart = obj.model:FindFirstChild("HumanoidRootPart")
                        if rootPart then
                            local spd = math.round(Vector3.new(rootPart.AssemblyLinearVelocity.X, 0, rootPart.AssemblyLinearVelocity.Z).Magnitude)
                            if spd > 24 then
                                table.insert(flags, { text = spd .. " spd", color = Color3.fromRGB(255, 100, 100) })
                            end
                        end

                        if player and player:GetAttribute("Cheating") then
                            table.insert(flags, { text = "Exploiting", color = Color3.fromRGB(255, 60, 60) })
                        end

                        for i, flag in ipairs(flags) do
                            local label = obj.cachedFlags[i]
                            if not label then
                                label = makeLabel(obj.flagsContainer)
                                label.TextXAlignment = Enum.TextXAlignment.Left
                                label.TextSize       = esp.FontSize
                                label.Size           = UDim2.new(1, 0, 0, esp.FontSize + 2)
                                label.ZIndex         = 10
                                obj.cachedFlags[i]   = label
                            end
                            if label.Text ~= flag.text then label.Text = flag.text end
                            label.TextColor3 = flag.color
                            label.Visible    = true
                        end

                        for i = #flags + 1, #obj.cachedFlags do
                            obj.cachedFlags[i].Visible = false
                        end
                    else
                        obj.flagsContainer.Visible = false
                    end
                end

                return false
            end,

            function(obj)
                for _, c in obj.partConns do
                    pcall(function() c:Disconnect() end)
                end
                obj.holder:Destroy()
                table.clear(obj.cachedFlags)
            end,

            function(obj, visible)
                obj.holder.Visible = visible
            end
        )
    end

    function esp:DropPlayer(player)
        local obj = esp.PlayerObjects[player]
        if not obj then return end
        if obj.model then esp.Objects[obj.model] = nil end
        pcall(obj.destroy, obj)
        esp.PlayerObjects[player] = nil
    end

    function esp:SpawnPlayer(player)
        if player == ESPLocal and not esp.ShowLocal then return end
        esp:DropPlayer(player)
        local char = player.Character
        if not char or not char.Parent then return end
        local humanoid = char:FindFirstChildWhichIsA("Humanoid") or char:WaitForChild("Humanoid", 10)
        local head     = char:FindFirstChild("Head") or char:WaitForChild("Head", 10)
        if not humanoid or not head or not char.Parent then return end
        esp.PlayerObjects[player] = esp:Create("character", char)
    end

    function esp:Refresh()
        local list = {}
        for player in esp.PlayerObjects do
            table.insert(list, player)
        end
        for _, player in ipairs(list) do
            esp:DropPlayer(player)
        end
        for _, player in ipairs(ESPPlayers:GetPlayers()) do
            if player.Character then
                esp:SpawnPlayer(player)
            end
        end
    end

    function esp:ImplementPlayerESP(showLocal)
        if not esp.Classes.character then
            esp:ImplementCharacterClass()
        end
        esp.ShowLocal = showLocal and true or false

        for _, c in esp.PlayerConns do
            pcall(function() c:Disconnect() end)
        end
        table.clear(esp.PlayerConns)

        local function hook(player)
            table.insert(esp.PlayerConns, player.CharacterAdded:Connect(function()
                task.defer(esp.SpawnPlayer, esp, player)
            end))
            table.insert(esp.PlayerConns, player.CharacterRemoving:Connect(function()
                esp:DropPlayer(player)
            end))
            if player.Character then
                task.defer(esp.SpawnPlayer, esp, player)
            end
        end

        for _, player in ipairs(ESPPlayers:GetPlayers()) do
            hook(player)
        end
        table.insert(esp.PlayerConns, ESPPlayers.PlayerAdded:Connect(function(player)
            hook(player)
        end))
        table.insert(esp.PlayerConns, ESPPlayers.PlayerRemoving:Connect(function(player)
            esp:DropPlayer(player)
        end))
    end

    function esp:Destroy()
        for _, c in esp.Connections do pcall(function() c:Disconnect() end) end
        table.clear(esp.Connections)
        for _, c in esp.PlayerConns do pcall(function() c:Disconnect() end) end
        table.clear(esp.PlayerConns)
        for _, o in esp.Objects do pcall(o.destroy, o) end
        table.clear(esp.Objects)
        table.clear(esp.PlayerObjects)
        table.clear(esp.Classes)
        esp.Gui:Destroy()
    end

    local frameClock = 0
    local recycle = {}

    table.insert(esp.Connections, ESPRun.RenderStepped:Connect(function(dt)
        if not esp.Configuration.Enabled then return end
        frameClock = frameClock + (dt or 0)
        if frameClock < esp.FrameInterval then return end
        frameClock = 0
        esp.Now = os.clock()

        if next(recycle) then table.clear(recycle) end
        for instance, object in esp.Objects do
            local ok, result = pcall(object.update, instance, object)
            if not ok then
                table.insert(recycle, instance)
            elseif result then
                table.insert(recycle, instance)
            end
        end
        if #recycle > 0 then
            for i = 1, #recycle do
                local instance = recycle[i]
                local object = esp.Objects[instance]
                if object then
                    esp.Objects[instance] = nil
                    pcall(object.destroy, object)
                end
                recycle[i] = nil
            end
        end
    end))

    esp:ImplementPlayerESP(false)

    return esp
end)()

--fake animations
local FakeAnims = (function()
    local M = { enabled=false, current={}, orig={}, saved=false }
    local Packages = {
        astronaut = { Idle1="rbxassetid://891621366", Idle2="rbxassetid://891633237", Walk="rbxassetid://891636393", Run="rbxassetid://891636393", Fall="rbxassetid://891617961", Jump="rbxassetid://891627522", Climb="rbxassetid://891609353", Swim="rbxassetid://891639666", SwimIdle="rbxassetid://891663592" },
        bold = { Idle1="rbxassetid://16738333868", Idle2="rbxassetid://16738334710", Walk="rbxassetid://16738340646", Run="rbxassetid://16738337225", Fall="rbxassetid://16738333171", Jump="rbxassetid://16738336650", Climb="rbxassetid://16738332169", Swim="rbxassetid://16738339158", SwimIdle="rbxassetid://16738339817" },
        bubbly = { Idle1="rbxassetid://910004836", Idle2="rbxassetid://910009958", Walk="rbxassetid://910034870", Run="rbxassetid://910025107", Fall="rbxassetid://910001910", Jump="rbxassetid://910016857", Climb="rbxassetid://909997997", Swim="rbxassetid://910028158", SwimIdle="rbxassetid://910030921" },
        cartoony = { Idle1="rbxassetid://742637544", Idle2="rbxassetid://742638445", Walk="rbxassetid://742640026", Run="rbxassetid://742638842", Fall="rbxassetid://742637151", Jump="rbxassetid://742637942", Climb="rbxassetid://742636889", Swim="rbxassetid://742639220", SwimIdle="rbxassetid://742639812" },
        knight = { Idle1="rbxassetid://657595757", Idle2="rbxassetid://657568135", Walk="rbxassetid://657552124", Run="rbxassetid://657564596", Fall="rbxassetid://657600338", Jump="rbxassetid://658409194", Climb="rbxassetid://658360781", Swim="rbxassetid://657560551", SwimIdle="rbxassetid://657557095" },
        levitation = { Idle1="rbxassetid://616006778", Idle2="rbxassetid://616008087", Walk="rbxassetid://616013216", Run="rbxassetid://616010382", Fall="rbxassetid://616005863", Jump="rbxassetid://616008936", Climb="rbxassetid://616003713", Swim="rbxassetid://616011509", SwimIdle="rbxassetid://616012453" },
        mage = { Idle1="rbxassetid://707742142", Idle2="rbxassetid://707855907", Walk="rbxassetid://707897309", Run="rbxassetid://707861613", Fall="rbxassetid://707829716", Jump="rbxassetid://707853694", Climb="rbxassetid://707826056", Swim="rbxassetid://707876443", SwimIdle="rbxassetid://707894699" },
        ninja = { Idle1="rbxassetid://656117400", Idle2="rbxassetid://656118341", Walk="rbxassetid://656121766", Run="rbxassetid://656118852", Fall="rbxassetid://656115606", Jump="rbxassetid://656117878", Climb="rbxassetid://656114359", Swim="rbxassetid://656119721", SwimIdle="rbxassetid://656121397" },
        oldschool = { Idle1="rbxassetid://5319828216", Idle2="rbxassetid://5319831086", Walk="rbxassetid://5319847204", Run="rbxassetid://5319844329", Fall="rbxassetid://5319839762", Jump="rbxassetid://5319841935", Climb="rbxassetid://5319816685", Swim="rbxassetid://5319850266", SwimIdle="rbxassetid://5319852613" },
        pirate = { Idle1="rbxassetid://750781874", Idle2="rbxassetid://750782770", Walk="rbxassetid://750785693", Run="rbxassetid://750783738", Fall="rbxassetid://750780242", Jump="rbxassetid://750782230", Climb="rbxassetid://750779899", Swim="rbxassetid://750784579", SwimIdle="rbxassetid://750785176" },
        rthro = { Idle1="rbxassetid://2510196951", Idle2="rbxassetid://2510197257", Walk="rbxassetid://2510202577", Run="rbxassetid://2510198475", Fall="rbxassetid://656115606", Jump="rbxassetid://656117878", Climb="rbxassetid://2510192778", Swim="rbxassetid://2510199791", SwimIdle="rbxassetid://2510201162" },
        stylish = { Idle1="rbxassetid://616136790", Idle2="rbxassetid://616138447", Walk="rbxassetid://616146177", Run="rbxassetid://616140816", Fall="rbxassetid://616134815", Jump="rbxassetid://616139451", Climb="rbxassetid://616133594", Swim="rbxassetid://616143378", SwimIdle="rbxassetid://616144772" },
        superhero = { Idle1="rbxassetid://616111295", Idle2="rbxassetid://616113536", Walk="rbxassetid://616122287", Run="rbxassetid://616117076", Fall="rbxassetid://616108001", Jump="rbxassetid://616115533", Climb="rbxassetid://616104706", Swim="rbxassetid://616119360", SwimIdle="rbxassetid://616120861" },
        toy = { Idle1="rbxassetid://782841498", Idle2="rbxassetid://782845736", Walk="rbxassetid://782843345", Run="rbxassetid://782842708", Fall="rbxassetid://782846423", Jump="rbxassetid://782847020", Climb="rbxassetid://782843869", Swim="rbxassetid://782844582", SwimIdle="rbxassetid://782845186" },
        vampire = { Idle1="rbxassetid://1083445855", Idle2="rbxassetid://1083450166", Walk="rbxassetid://1083473930", Run="rbxassetid://1083462077", Fall="rbxassetid://1083443587", Jump="rbxassetid://1083455352", Climb="rbxassetid://1083439238", Swim="rbxassetid://1083464683", SwimIdle="rbxassetid://1083467779" },
        werewolf = { Idle1="rbxassetid://1083195517", Idle2="rbxassetid://1083214717", Walk="rbxassetid://1083178339", Run="rbxassetid://1083216690", Fall="rbxassetid://1083189019", Jump="rbxassetid://1083218792", Climb="rbxassetid://1083182000", Swim="rbxassetid://1083222527", SwimIdle="rbxassetid://1083222527" },
        zombie = { Idle1="rbxassetid://616158929", Idle2="rbxassetid://616160636", Walk="rbxassetid://616168032", Run="rbxassetid://616163682", Fall="rbxassetid://616157476", Jump="rbxassetid://616161997", Climb="rbxassetid://18537363391", Swim="rbxassetid://616165109", SwimIdle="rbxassetid://616166655" },
        adidas = { Idle1="rbxassetid://18537376492", Idle2="rbxassetid://18537371272", Walk="rbxassetid://18537392113", Run="rbxassetid://18537384040", Fall="rbxassetid://18537367238", Jump="rbxassetid://18537380791", Climb="rbxassetid://18537363391", Swim="rbxassetid://18537389531", SwimIdle="rbxassetid://18537387180" },
        fake_r6 = { Idle1="rbxassetid://12521158637", Idle2="rbxassetid://12521162526", Walk="rbxassetid://126997486407971", Run="rbxassetid://126997486407971", Fall="rbxassetid://12520972571", Jump="rbxassetid://12520880485", Climb="rbxassetid://12520982150", Swim="rbxassetid://12520993168", SwimIdle="rbxassetid://2510201162" },
    }
    local SLOTS = { Idle1={"idle","Animation1"}, Idle2={"idle","Animation2"}, Walk={"walk","WalkAnim"}, Run={"run","RunAnim"}, Swim={"swim","Swim"}, SwimIdle={"swimidle","SwimIdle"}, Jump={"jump","JumpAnim"}, Fall={"fall","FallAnim"}, Climb={"climb","ClimbAnim"} }
    local function getAnimate() local char = LP.Character; return char and char:FindFirstChild("Animate") end
    local function resolve(animate, path) local obj = animate; for _, name in ipairs(path) do obj = obj and obj:FindFirstChild(name) end; return obj end
    local function saveOriginals() local animate = getAnimate(); if not animate then return end; M.orig = {}; for slot, path in pairs(SLOTS) do local obj = resolve(animate, path); if obj and obj:IsA("Animation") then M.orig[slot] = obj.AnimationId end end; M.saved = true end
    local function apply()
        local animate = getAnimate(); if not animate then return end
        animate.Enabled = false
        local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid"); local animator = hum and hum:FindFirstChildOfClass("Animator")
        if animator then for _, t in ipairs(animator:GetPlayingAnimationTracks()) do pcall(function() t:Stop() end) end end
        for slot, path in pairs(SLOTS) do local id = M.current[slot]; if id then local obj = resolve(animate, path); if obj and obj:IsA("Animation") then obj.AnimationId = id end end end
        animate.Enabled = true
    end
    function M.applyPackage(name) if not name or not Packages[name] then return end; M.current = {}; for k, v in pairs(Packages[name]) do M.current[k] = v end; if M.enabled then apply() end end
    function M.setSlot(slot, id)
        if not slot then return end
        if not id or id == "" then M.current[slot] = nil
        else if not id:find("rbxassetid://") then id = "rbxassetid://" .. id end; M.current[slot] = id end
        if M.enabled then apply() end
    end
    function M.reset()
        M.current = {}
        saveOriginals() -- Always re-save current avatar animations as defaults
        if M.enabled then
            local animate = getAnimate()
            if animate then animate.Enabled = false; for slot, path in pairs(SLOTS) do if M.orig[slot] then local obj = resolve(animate, path); if obj and obj:IsA("Animation") then obj.AnimationId = M.orig[slot] end end end; animate.Enabled = true end
        end
    end
    function M.setEnabled(v) M.enabled = v and true or false; if M.enabled then if not M.saved then saveOriginals() end; apply() else M.reset() end end
    LP.CharacterAdded:Connect(function() if M.enabled then task.wait(0.5); M.saved = false; saveOriginals(); apply() end end)
    M.Packages = Packages
    return M
end)()

--armor module (MOVED UP - must exist before auto buy loop uses it)
local ArmorModule = {}
local ARMOR_ATTRIBUTES = {"Armor", "ArmorPercent", "ArmorPercentage", "ArmorValue", "Shield"}; local ARMOR_MAX_ATTRIBUTES = {"MaxArmor", "ArmorMax", "MaxShield"}; local ARMOR_VALUES = {"Armor", "ArmorValue", "Shield"}; local DEFAULT_MAX_ARMOR = 200
local function findAttribute(container, names) if not container then return nil end; for _, n in ipairs(names) do local v = container:GetAttribute(n); if v ~= nil then return v, n end end return nil end
local function findValueObject(container, names) if not container then return nil end; for _, n in ipairs(names) do local v = container:FindFirstChild(n); if v and (v:IsA("NumberValue") or v:IsA("IntValue")) then return v.Value, n, v end end return nil end
function ArmorModule.get(targetPlayer)
    if not targetPlayer or not targetPlayer.Parent then return nil end
    local character = targetPlayer.Character; if not character then return nil end
    local humanoid = character:FindFirstChildOfClass("Humanoid"); if not humanoid then return nil end
    local armor = findAttribute(humanoid, ARMOR_ATTRIBUTES)
    if armor ~= nil then local maxArmor = findAttribute(humanoid, ARMOR_MAX_ATTRIBUTES) or DEFAULT_MAX_ARMOR; return { percent = math.clamp((armor / maxArmor) * 100, 0, 100), current = armor, max = maxArmor } end
    armor = findAttribute(character, ARMOR_ATTRIBUTES)
    if armor ~= nil then local maxArmor = findAttribute(character, ARMOR_MAX_ATTRIBUTES) or DEFAULT_MAX_ARMOR; return { percent = math.clamp((armor / maxArmor) * 100, 0, 100), current = armor, max = maxArmor } end
    for _, container in ipairs({humanoid, character}) do
        local value = findValueObject(container, ARMOR_VALUES)
        if value ~= nil then local maxValue = findValueObject(container, ARMOR_MAX_ATTRIBUTES); local max = maxValue or DEFAULT_MAX_ARMOR; return { percent = math.clamp((value / max) * 100, 0, 100), current = value, max = max } end
    end
    return { percent = 0, current = 0, max = DEFAULT_MAX_ARMOR }
end
function ArmorModule.getColor(percent) if percent >= 75 then return Color3.fromRGB(90, 170, 255) elseif percent >= 50 then return Color3.fromRGB(60, 130, 230) elseif percent >= 25 then return Color3.fromRGB(45, 95, 200) else return Color3.fromRGB(30, 60, 160) end end

--auto buy
local AutoBuyState = { AutoFood=false, SelectedFood="[Pizza]", AutoArmor=false, SelectedArmor="[Medium Armor]", AutoGun=false, SelectedGun="[Silencer]" }
local buyingFood = false
local buyingArmor = false
local buyingGun = false

-- teleport-to-pad click function
local function buyAt(name)
    if type(fireclickdetector) ~= "function" then return false, "no fireclickdetector" end
    local map = Workspace:FindFirstChild("MAP")
    local pads = map and map:FindFirstChild("Pads")
    local pad = pads and pads:FindFirstChild(name)
    if not pad then return false, "no pad " .. name end
    local det = pad:FindFirstChildOfClass("ClickDetector")
    if not det then return false, "no ClickDetector on " .. name end
    local char = LP.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return false, "no character" end

    local saved = root.CFrame
    local padPos = pad:GetPivot().Position
    root.CFrame = CFrame.new(padPos + Vector3.new(0, 3, 3))
    task.wait(0.2)
    pcall(fireclickdetector, det)
    task.wait(0.3)
    if root.Parent then root.CFrame = saved end
    return true
end

-- override so the loop uses teleporting version
local function SafeFireClickDetector(padName) return buyAt(padName) end

local function hasToolInInventory(toolName)
    if not toolName then return false end
    local backpack = LP:FindFirstChild("Backpack")
    if backpack then
        for _, tool in ipairs(backpack:GetChildren()) do
            if tool:IsA("Tool") and tool.Name == toolName then return true end
        end
    end
    local character = LP.Character
    if character then
        for _, tool in ipairs(character:GetChildren()) do
            if tool:IsA("Tool") and tool.Name == toolName then return true end
        end
    end
    return false
end

task.spawn(function()
    while task.wait(0.5) do
        -- auto buy food: only buy when food NOT in inventory/backpack, and not currently buying
        if AutoBuyState.AutoFood and AutoBuyState.SelectedFood then
            local hasFood = hasToolInInventory(AutoBuyState.SelectedFood)
            if hasFood then
                buyingFood = false -- reset when food appears
            elseif not buyingFood then
                buyingFood = true
                pcall(SafeFireClickDetector, AutoBuyState.SelectedFood)
            end
        else
            buyingFood = false -- reset when disabled
        end

        -- auto buy armor: buy when armor == 0, re-buy when lost (no one-time flag)
        if AutoBuyState.AutoArmor and AutoBuyState.SelectedArmor then
            local armorData = ArmorModule.get(LP)
            local currentArmor = armorData and armorData.current or 0
            if currentArmor == 0 then
                if not buyingArmor then
                    buyingArmor = true
                    pcall(SafeFireClickDetector, AutoBuyState.SelectedArmor)
                end
            else
                buyingArmor = false -- reset when armor is gained, allows re-buy when lost
            end
        else
            buyingArmor = false -- reset if auto armor disabled
        end

        -- auto buy guns: only buy when gun NOT in inventory/backpack, and not currently buying
        if AutoBuyState.AutoGun and AutoBuyState.SelectedGun then
            local hasGun = hasToolInInventory(AutoBuyState.SelectedGun)
            if hasGun then
                buyingGun = false -- reset when gun appears
            elseif not buyingGun then
                buyingGun = true
                pcall(SafeFireClickDetector, AutoBuyState.SelectedGun)
            end
        else
            buyingGun = false -- reset when disabled
        end
    end
end)
--auto stomp
local StompState = { Enabled=false, Mode="normal" }
local stompLastFire, stompFirstFired = 0, false
RunService.RenderStepped:Connect(function()
    if StompState.Enabled then
        local remote = ReplicatedStorage:FindFirstChild("MAINEVENT") or ReplicatedStorage:FindFirstChild("MainEvent")
        if remote then
            if StompState.Mode == "normal" then
                if not stompFirstFired then pcall(function() remote:FireServer("STOMP") end); stompLastFire, stompFirstFired = tick(), true
                elseif tick() - stompLastFire >= 0.8 then pcall(function() remote:FireServer("STOMP") end); stompLastFire = tick() end
            else if tick() - stompLastFire >= 0.05 then pcall(function() remote:FireServer("STOMP") end); stompLastFire = tick() end end
        end
    else stompFirstFired = false end
end)

--auto reload
local AutoReloadState = { Enabled=false }
RunService.RenderStepped:Connect(function()
    if not AutoReloadState.Enabled then return end
    local char = LP.Character; if not char then return end
    local tool = char:FindFirstChildOfClass("Tool"); if not tool then return end
    local ammo = tool:FindFirstChild("AMMO")
    if ammo and ammo.Value <= 0 then local rl = tool:FindFirstChild("rl"); if rl then pcall(function() rl:FireServer() end) end end
end)

--anti stomp
local AntiStompState = { Enabled=false }
local antiStompResetting = false
local function antiStomp_OnCharacter(character)
    local humanoid = character:WaitForChild("Humanoid", 5); if not humanoid then return end
    antiStompResetting = false
    humanoid.HealthChanged:Connect(function(health)
        if not AntiStompState.Enabled or antiStompResetting then return end
        if health >= 1 and health <= 20 then
            antiStompResetting = true; task.wait(0.1)
            if humanoid.Parent and humanoid.Health > 0 then pcall(function() humanoid.Health = 0 end) end
            antiStompResetting = false
        end
    end)
end
LP.CharacterAdded:Connect(antiStomp_OnCharacter)
if LP.Character then antiStomp_OnCharacter(LP.Character) end

--menu

local notificationsOff = false

local function menuNotify(title, text)
    if notificationsOff then return end
    pcall(function()
        library.notifications:create_notification({ name = tostring(title), info = tostring(text), lifetime = 3 })
    end)
end

_G.nebula_notify = menuNotify

-- ===== AUTO SHOOT BUTTON (shown by the "Show Auto Shoot Button" toggle) =====
local autoShootBtnGui, autoShootBtn, autoShootIcon, autoShootFallback = nil, nil, nil, nil
local autoShootBtnVisible = false
local function buildAutoShootBtn()
    if autoShootBtnGui and autoShootBtnGui.Parent then return end
    autoShootBtnGui = Instance.new("ScreenGui"); autoShootBtnGui.Name = "crispy_autoshoot"; autoShootBtnGui.ResetOnSpawn = false; autoShootBtnGui.IgnoreGuiInset = true; autoShootBtnGui.DisplayOrder = 999; autoShootBtnGui.Enabled = autoShootBtnVisible; autoShootBtnGui.Parent = LP:WaitForChild("PlayerGui")
    autoShootBtn = Instance.new("TextButton"); autoShootBtn.Size = UDim2.new(0, 100, 0, 100); autoShootBtn.Position = UDim2.new(0, 16, 0.5, 60); autoShootBtn.BackgroundColor3 = Color3.fromRGB(15, 15, 20); autoShootBtn.BackgroundTransparency = 0.35; autoShootBtn.Text = ""; autoShootBtn.AutoButtonColor = false; autoShootBtn.Active = true; autoShootBtn.Draggable = true; autoShootBtn.Parent = autoShootBtnGui
    Instance.new("UICorner", autoShootBtn).CornerRadius = UDim.new(0, 14)
    autoShootIcon = Instance.new("ImageLabel"); autoShootIcon.Size = UDim2.new(0, 72, 0, 72); autoShootIcon.Position = UDim2.new(0.5, -36, 0.5, -36); autoShootIcon.BackgroundTransparency = 1; autoShootIcon.Image = "rbxassetid://7733961908"; autoShootIcon.ImageColor3 = Color3.fromRGB(255, 255, 255); autoShootIcon.ScaleType = Enum.ScaleType.Fit; autoShootIcon.Visible = false; autoShootIcon.Parent = autoShootBtn
    autoShootFallback = Instance.new("TextLabel"); autoShootFallback.Size = UDim2.new(1, 0, 1, 0); autoShootFallback.BackgroundTransparency = 1; autoShootFallback.Text = "A"; autoShootFallback.TextColor3 = Color3.fromRGB(255, 255, 255); autoShootFallback.TextSize = 44; autoShootFallback.Font = Enum.Font.GothamBlack; autoShootFallback.Visible = true; autoShootFallback.Parent = autoShootBtn
    task.spawn(function() task.wait(2.5); if not autoShootIcon.IsLoaded then autoShootIcon.Visible = false; autoShootFallback.Visible = true end end)
    autoShootBtn.MouseButton1Click:Connect(function()
        local newState = not AutoFire.enabled
        AutoFire.setEnabled(newState)
        menuNotify("auto shoot", newState and "enabled" or "disabled")
    end)
end
RunService.RenderStepped:Connect(function()
    if not autoShootBtn or not autoShootBtn.Parent then return end
    local on = AutoFire.enabled
    autoShootIcon.ImageColor3 = Color3.fromRGB(255, 255, 255); autoShootFallback.TextColor3 = Color3.fromRGB(255, 255, 255)
    autoShootIcon.ImageTransparency = on and 0 or 0.45; autoShootFallback.TextTransparency = on and 0 or 0.45
    autoShootBtn.BackgroundTransparency = on and 0.15 or 0.5
end)

local window = library:window({ name = "nebula.", suffix = "tech", gameInfo = "Da Strike" })
local ICON_ID = "rbxassetid://89062511801083"
task.defer(function()
    local root = library["items"]
    if not root then return end
    for _, d in ipairs(root:GetDescendants()) do
        if d:IsA("TextLabel") and string.find(d.Text, "nebula") then
            -- reset to left-aligned, sitting at same Y
            d.TextXAlignment = Enum.TextXAlignment.Left
            d.AnchorPoint = Vector2.new(0, 0.5)
            d.Position = UDim2.new(0, 54, 0, 35)
            d.Size = UDim2.new(1, -54, 0, 40)

            local icon = Instance.new("ImageLabel")
            icon.BackgroundTransparency = 1
            icon.Image = ICON_ID
            icon.Size = UDim2.new(0, 38, 0, 38)
            icon.AnchorPoint = Vector2.new(0, 0.5)
            icon.Position = UDim2.new(0, 10, 0, 35)
            icon.ZIndex = 10
            icon.Parent = d.Parent
            break
        end
    end
end)
local IS_MOBILE = UIS.TouchEnabled and not UIS.KeyboardEnabled
--aim viewer
local AimViewer = (function()
    local M = { enabled = false, whitelist = {}, aimviewAll = false }
    local lines = {}
    local folder = nil
    local conn = nil
    local GREEN = Color3.fromRGB(90, 220, 130)
    local RED = Color3.fromRGB(225, 85, 85)
    local MAX_DIST = 400

    local function playerFromPart(part)
        if not part then return nil end
        local node = part
        for _ = 1, 6 do
            if not node then return nil end
            local ok, plr = pcall(function() return Players:GetPlayerFromCharacter(node) end)
            if ok and plr then return plr end
            node = node.Parent
        end
        return nil
    end

    local function validPos(pos)
        if typeof and typeof(pos) ~= "Vector3" then return false end
        if pos.X ~= pos.X or pos.Y ~= pos.Y or pos.Z ~= pos.Z then return false end
        if pos.X == 0 and pos.Y == 0 and pos.Z == 0 then return false end
        if math.abs(pos.X) > 100000 or math.abs(pos.Y) > 100000 or math.abs(pos.Z) > 100000 then return false end
        return true
    end

    local function aimPoint(plr, head)
        local backpack = plr:FindFirstChild("Backpack")
        local attr = backpack and backpack:GetAttribute("AimPosition")
        if attr and validPos(attr) then return attr end
        return head.Position + (head.CFrame.LookVector * 50)
    end

    local function hitsPlayer(origin, delta, ownerChar)
        local dist = delta.Magnitude
        if dist < 0.1 or not workspace.Raycast then return false end
        local params
        if RaycastParams then
            pcall(function()
                params = RaycastParams.new()
                local filter = Enum.RaycastFilterType and (Enum.RaycastFilterType.Exclude or Enum.RaycastFilterType.Blacklist)
                if filter then params.FilterType = filter end
                local ignore = {}
                if ownerChar then table.insert(ignore, ownerChar) end
                if player and player.Character then table.insert(ignore, player.Character) end
                params.FilterDescendantsInstances = ignore
            end)
        end
        local ok, result = pcall(function() return workspace:Raycast(origin, delta.Unit * dist, params) end)
        if ok and result and result.Instance then
            return playerFromPart(result.Instance) ~= nil
        end
        return false
    end

    local function ensureFolder()
        if folder and folder.Parent then return folder end
        local ok, created = pcall(function()
            local f = Instance.new("Folder")
            f.Name = "nebula_aimview"
            f.Parent = workspace
            return f
        end)
        if ok then folder = created end
        return folder
    end

    local function makeLine(name)
        local ok, part = pcall(function()
            local p = Instance.new("Part")
            p.Name = tostring(name) .. "_AimLine"
            p.Anchored = true
            p.CanCollide = false
            p.CanQuery = false
            p.CanTouch = false
            p.CastShadow = false
            p.Massless = true
            p.Locked = true
            p.Material = Enum.Material.Neon
            p.Color = RED
            p.Size = Vector3.new(0.08, 0.08, 1)
            p.Transparency = 0
            p.Parent = ensureFolder()
            return p
        end)
        return ok and part or nil
    end

    local function dropLine(plr)
        local line = lines[plr]
        if line then
            pcall(function() line:Destroy() end)
            lines[plr] = nil
        end
    end

    local greenState = {}

    local function hasGunEquipped(plr)
        local char = plr.Character
        if not char then return false end
        for _, tool in ipairs(char:GetChildren()) do
            if tool:IsA("Tool") then
                local name = tool.Name
                -- Exact gun names from the game (Da Strike)
                local gunNames = {
                    "[Silencer]", "[USP]", "[Tactical Shotgun]",
                    "[Double Barrel]", "[Revolver]", "[DB]",
                    "[Shotgun]", "[Pistol]", "[Rifle]",
                    "[AK-47]", "[AR]", "[SMG]", "[Glock]", "[Deagle]",
                    -- Short names / aliases
                    "rev", "revolver", "db", "doublebarrel", "double barrel",
                    "silencer", "usp", "tactical", "shotgun", "pistol", "rifle",
                    "ak47", "ak-47", "ar", "smg", "glock", "deagle"
                }
                -- Exact match (case-insensitive)
                local lowerName = name:lower()
                for _, gunName in ipairs(gunNames) do
                    if lowerName == gunName:lower() then
                        return true
                    end
                end
                -- Fallback: check for bracket notation (most guns in Da Strike use [Name])
                if name:sub(1,1) == "[" and name:sub(-1) == "]" then
                    -- Additional check: has AMMO or gun-like children
                    if tool:FindFirstChild("AMMO") or tool:FindFirstChild("Clip") or tool:FindFirstChild("Fire") or tool:FindFirstChild("Shoot") then
                        return true
                    end
                end
            end
        end
        return false
    end

    local function shouldAimview(plr)
        if not hasGunEquipped(plr) then
            -- Debug: print why not showing
            -- print("No gun equipped for " .. plr.Name)
            return false
        end
        if M.aimviewAll then
            -- print("Aimview all enabled for " .. plr.Name)
            return true
        end
        local inWhitelist = M.whitelist[plr.Name] == true
        -- if not inWhitelist then print("Not in whitelist: " .. plr.Name) end
        return inWhitelist
    end

    local function updateLine(plr, doCast)
        if not shouldAimview(plr) then
            local line = lines[plr]
            if line then line.Transparency = 1 end
            return
        end
        local line = lines[plr]
        if not line or not line.Parent then
            line = makeLine(plr.Name)
            lines[plr] = line
        end
        if not line then return end
        local char = plr.Character
        local head = char and char:FindFirstChild("Head")
        if not head then
            line.Transparency = 1
            return
        end
        local aimPos = aimPoint(plr, head)
        local delta = aimPos - head.Position
        local dist = delta.Magnitude
        if dist < 0.1 or dist > MAX_DIST then
            line.Transparency = 1
            return
        end
        line.Size = Vector3.new(0.08, 0.08, dist)
        line.CFrame = CFrame.lookAt(head.Position, aimPos) * CFrame.new(0, 0, -dist / 2)
        if doCast then
            greenState[plr] = hitsPlayer(head.Position, delta, char)
        end
        line.Color = greenState[plr] and GREEN or RED
        line.Transparency = 0
    end

    local function clearLines()
        for plr in pairs(lines) do dropLine(plr) end
        if folder then
            pcall(function() folder:Destroy() end)
            folder = nil
        end
    end

    local castClock = 0

    local function update(dt)
        castClock = castClock + (dt or 0)
        local doCast = castClock >= 0.1
        if doCast then castClock = 0 end
        local present = {}
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= player then
                present[plr] = true
                if plr.Character then updateLine(plr, doCast) end
            end
        end
        for plr in pairs(lines) do
            if not present[plr] then dropLine(plr) end
        end
    end

    function M.setEnabled(v)
        M.enabled = v and true or false
        if M.enabled then
            if not conn then
                conn = RunService.RenderStepped:Connect(function(dt)
                    if not M.enabled then return end
                    if not pcall(update, dt) then
                        M.enabled = false
                        clearLines()
                    end
                end)
            end
        else
            if conn then conn:Disconnect(); conn = nil end
            clearLines()
        end
    end

    function M.setWhitelist(list)
        M.whitelist = list or {}
    end

    function M.setAimviewAll(v)
        M.aimviewAll = v and true or false
    end

    return M
end)()

--anti aim
local AntiAim = (function()
    local M = { enabled = false, supported = false }
    local mode = "Mouse"
    local lastPos = nil
    local lastDraw = 0
    local labelObj = nil
    local installed = false

    local function mousePos()
        local ok, p = pcall(function() return LP:GetMouse().Hit.Position end)
        if ok and p then return p end
        return Vector3.zero
    end

    local function cameraPos()
        local cam = workspace.CurrentCamera
        if not cam then return mousePos() end
        local origin = cam.CFrame.Position
        local dir = cam.CFrame.LookVector * 2000
        if RaycastParams and workspace.Raycast then
            local ok, hit = pcall(function()
                local params = RaycastParams.new()
                local filter = Enum.RaycastFilterType and (Enum.RaycastFilterType.Exclude or Enum.RaycastFilterType.Blacklist)
                if filter then params.FilterType = filter end
                params.FilterDescendantsInstances = { LP.Character }
                return workspace:Raycast(origin, dir, params)
            end)
            if ok and hit then return hit.Position end
        end
        return origin + cam.CFrame.LookVector * 100
    end

    local function targetPos()
        if mode == "Camera" then
            local ok, p = pcall(cameraPos)
            if ok and p then return p end
        end
        return mousePos()
    end

    local function isOurCall()
        if type(checkcaller) == "function" then
            local ok, res = pcall(checkcaller)
            return ok and res or false
        end
        return false
    end

    local function report(pos)
        lastPos = pos
        if not labelObj then return end
        local now = os.clock()
        if now - lastDraw < 0.1 then return end
        lastDraw = now
        pcall(function()
            labelObj:Set(string.format("%d, %d, %d", math.floor(pos.X + 0.5), math.floor(pos.Y + 0.5), math.floor(pos.Z + 0.5)))
        end)
    end

    local function install()
        if installed then return true end
        if type(hookmetamethod) ~= "function" or type(getnamecallmethod) ~= "function" then
            return false
        end
        local old
        local ok = pcall(function()
            old = hookmetamethod(game, "__namecall", function(self, ...)
                if M.enabled and getnamecallmethod() == "FireServer" and not isOurCall() then
                    local called, name = pcall(function() return self.Name end)
                    if called and (name == "MainEvent" or name == "MAINEVENT") then
                        local args = { ... }
                        if args[1] == "UpdateMousePos" and old then
                            args[2] = targetPos()
                            report(args[2])
                            return old(self, table.unpack(args))
                        end
                    end
                end
                return old and old(self, ...)
            end)
        end)
        installed = ok
        M.supported = ok
        return ok
    end

    function M.setMode(v)
        if v == "Camera" or v == "Mouse" then mode = v end
    end
    function M.setLabel(obj) labelObj = obj end
    function M.getLast() return lastPos end

    function M.setEnabled(v)
        M.enabled = v and true or false
        if not M.enabled then return true end
        if not install() then
            M.enabled = false
            return false
        end
        return true
    end

    return M
end)()

--staff notifier
local StaffNotifier = (function()
    local M = { enabled = false }
    local GROUP_IDS = { 1072210610, 15357285 }
    local CHECK_INTERVAL = 1
    local NOTIFY_INTERVAL = 15
    local remind = true
    local lastCheck = 0
    local lastNotify = {}
    local cache = {}
    local conn

    local function send(text)
        if _G.nebula_notify then pcall(_G.nebula_notify, "staff", tostring(text)) end
    end

    local function isStaff(plr, refresh)
        if not plr or plr == LP or plr == player then return false end
        local entry = cache[plr]
        if entry and not refresh and (tick() - entry.t) < 10 then
            return entry.v
        end
        local found = false
        for _, id in ipairs(GROUP_IDS) do
            local ok, res = pcall(function() return plr:IsInGroup(id) end)
            if ok and res then
                found = true
                break
            end
        end
        cache[plr] = { v = found, t = tick() }
        return found
    end

    local function announce(prefix, plr)
        lastNotify[plr] = tick()
        send(prefix .. " • " .. (plr.DisplayName and (plr.DisplayName .. " (@" .. plr.Name .. ")") or plr.Name))
    end

    local function checkExisting()
        for _, plr in ipairs(Players:GetPlayers()) do
            if isStaff(plr, true) then
                announce("staff in-game", plr)
            end
        end
    end

    function M.setGroups(list)
        local ids = {}
        if type(list) == "string" then
            for piece in string.gmatch(list, "[^,;%s]+") do
                local id = tonumber(piece)
                if id then table.insert(ids, id) end
            end
        elseif type(list) == "table" then
            for _, id in ipairs(list) do
                id = tonumber(id)
                if id then table.insert(ids, id) end
            end
        end
        if #ids > 0 then
            GROUP_IDS = ids
            cache = {}
        end
    end

    function M.setRemind(v) remind = v and true or false end
    function M.setRemindInterval(v) NOTIFY_INTERVAL = math.clamp(tonumber(v) or 15, 5, 300) end

    function M.checkNow()
        checkExisting()
    end

    function M.setEnabled(v)
        M.enabled = v and true or false
        if M.enabled then
            cache, lastNotify, lastCheck = {}, {}, 0
            checkExisting()
            if not conn then
                conn = RunService.Heartbeat:Connect(function(dt)
                    if not M.enabled then return end
                    lastCheck = lastCheck + (dt or 0)
                    if lastCheck < CHECK_INTERVAL then return end
                    lastCheck = 0
                    local now = tick()
                    for _, plr in ipairs(Players:GetPlayers()) do
                        if isStaff(plr) then
                            local last = lastNotify[plr]
                            if not last or (now - last) >= NOTIFY_INTERVAL then
                                if remind then
                                    announce("staff in-game", plr)
                                else
                                    lastNotify[plr] = now
                                end
                            end
                        end
                    end
                end)
            end
        else
            if conn then conn:Disconnect(); conn = nil end
            cache = {}
            lastNotify = {}
        end
    end

    Players.PlayerAdded:Connect(function(plr)
        if not M.enabled then return end
        if isStaff(plr, true) then
            announce("staff joined", plr)
        end
    end)
    Players.PlayerRemoving:Connect(function(plr)
        if not M.enabled then return end
        local wasStaff = isStaff(plr) or (cache[plr] and cache[plr].v)
        cache[plr] = nil
        lastNotify[plr] = nil
        if wasStaff then
            send("staff left • " .. (plr.DisplayName and (plr.DisplayName .. " (@" .. plr.Name .. ")") or plr.Name))
        end
    end)

    return M
end)()



local function setLabel(lbl, text)
    if lbl and lbl.items and lbl.items.name then lbl.items.name.Text = tostring(text) end
end

local function partsFromValue(v)
    local parts = {}
    if type(v) == "table" then
        for _, name in ipairs(v) do if HITPART_MAP[name] then table.insert(parts, HITPART_MAP[name]) end end
    elseif type(v) == "string" and HITPART_MAP[v] then
        table.insert(parts, HITPART_MAP[v])
    end
    if #parts == 0 then parts = { "Head" } end
    return parts
end

-- ===== LEGITBOT =====
window:seperator({name = "Combat"})
local lt_ta = window:tab({ name = "Target Aim", tabs = { "Main" } })
local lt_sa = window:tab({ name = "Silent Aim", tabs = { "Main" } })
local lt_as = window:tab({ name = "Auto Shoot", tabs = { "Main" } })
local lt_tb = window:tab({ name = "Triggerbot", tabs = { "Main" } })
window:seperator({name = "Rage"})
local targ_main = window:tab({ name = "Rage", tabs = { "Main" } })

-- Target Aim
local ta_sec = lt_ta:column({}):section({ name = "Target Aim", default = true })
local taOn = false
local ta_enable = ta_sec:toggle({ type = "toggle", name = "Enabled", default = false, callback = function(v)
    taOn = v
    Aimlock.setEnabled(v); menuNotify("target aim", v and "enabled" or "disabled")
end })
local ta_key = IS_MOBILE and { key = nil } or ta_sec:keybind({ name = "Toggle Key", key = Enum.KeyCode.Q, callback = function() end })
UIS.InputBegan:Connect(function(input, gp)
    if gp then return end
    if typeof(ta_key.key) == "EnumItem" and input.KeyCode == ta_key.key then
        ta_enable.set(not taOn)
    end
end)
ta_sec:toggle({ type = "toggle", name = "Camlock", default = true, callback = function(v) Aimlock.setCamlock(v) end })
ta_sec:toggle({ type = "toggle", name = "Cam Smooth", default = true, callback = function(v) Aimlock.setCamSmooth(v) end })
ta_sec:slider({ name = "Cam Smooth %", min = 1, max = 100, interval = 1, default = 100, callback = function(v) Aimlock.setCamSmoothValue(v / 100) end })
ta_sec:toggle({ type = "toggle", name = "Dot Circle", default = true, callback = function(v) Aimlock.Settings.ShowTargetDot = v end })
ta_sec:colorpicker({ name = "Dot Color", color = WHITE, callback = function(c)
    Aimlock.Settings.TargetDotColor = c; Aimlock.Settings.TargetDotColor2 = c
end })
ta_sec:dropdown({ name = "Method", items = { "Namecall", "Index", "Raycast" }, default = "Namecall", callback = function(v) Aimlock.setMethod(v) end })
ta_sec:toggle({ type = "toggle", name = "Wallcheck", default = false, callback = function(v) Aimlock.setWallCheck(v) end })
ta_sec:toggle({ type = "toggle", name = "Knocked Check", default = false, callback = function(v) Aimlock.Settings.Checks.Knocked = v end })
ta_sec:toggle({ type = "toggle", name = "Forcefield Check", default = false, callback = function(v) Aimlock.setForcefieldCheck(v) end })
ta_sec:toggle({ type = "toggle", name = "Knife Check", default = false, callback = function(v) Aimlock.setKnifeCheck(v) end })

local ta_opts = lt_ta:column({}):section({ name = "Target Aim Options", default = true })
ta_opts:dropdown({ name = "Aim Part", items = HitParts, default = { "head" }, multi = true, callback = function(v) Aimlock.setAimPart(partsFromValue(v)) end })
ta_opts:slider({ name = "X Prediction", min = 0, max = 1, interval = 0.001, default = 0.134, callback = function(v) Aimlock.setHPrediction(v) end })
ta_opts:slider({ name = "Y Prediction", min = 0, max = 1, interval = 0.001, default = 0.134, callback = function(v) Aimlock.setVPrediction(v) end })
ta_opts:toggle({ type = "toggle", name = "Anti Ground Shots", default = true, callback = function(v) Aimlock.Settings.AntiGroundShots = v end })
ta_opts:slider({ name = "Anti Ground Mult", min = 0, max = 1, interval = 0.01, default = 0.2, callback = function(v) Aimlock.Settings.AntiGroundMult = v end })
ta_opts:toggle({ type = "toggle", name = "Auto Air", default = true, callback = function(v) Aimlock.setAutoAir(v) end })
ta_opts:slider({ name = "Auto Air Delay", min = 0, max = 1, interval = 0.01, default = 0.2, callback = function(v) Aimlock.setAutoAirDelay(v) end })
ta_opts:toggle({ type = "toggle", name = "Auto Lock if rejoin", default = false, callback = function(v) Aimlock.setAutoRelock(v) end })

-- Silent Aim (TB-style, from crispy_silent_aim_tb_full.lua)
local sa_sec = lt_sa:column({}):section({ name = "Silent Aim", default = true })
sa_sec:toggle({ type = "toggle", name = "Enabled", default = false, callback = function(v)
    SilentAimPrediction.setEnabled(v); menuNotify("silent aim", v and "enabled" or "disabled")
end })
sa_sec:dropdown({ name = "Aim Part", items = HitParts, default = { "head" }, multi = true, callback = function(v) SilentAimPrediction.setAimPart(partsFromValue(v)) end })
sa_sec:toggle({ type = "toggle", name = "FOV Visible", default = true, callback = function(v) SilentAimPrediction.setFOVVisible(v) end })
sa_sec:slider({ name = "FOV Size", min = 1, max = 100, interval = 1, default = 80, callback = function(v) SilentAimPrediction.setFOV(v) end })
sa_sec:slider({ name = "FOV Transparency %", min = 1, max = 100, interval = 1, default = 50, callback = function(v) SilentAimPrediction.setFOVTransparency(v) end })
sa_sec:colorpicker({ name = "FOV Inner Color", color = DARK_PURPLE, callback = function(c) SilentAimPrediction.setFOVInnerColor(c) end })
sa_sec:colorpicker({ name = "FOV Outer Color", color = DARK_PURPLE, callback = function(c) SilentAimPrediction.setFOVOuterColor(c) end })
sa_sec:slider({ name = "H Prediction", min = 0, max = 1, interval = 0.001, default = 0.134, callback = function(v) SilentAimPrediction.setHPrediction(v) end })
sa_sec:slider({ name = "V Prediction", min = 0, max = 1, interval = 0.001, default = 0.134, callback = function(v) SilentAimPrediction.setVPrediction(v) end })
sa_sec:toggle({ type = "toggle", name = "Wallcheck", default = false, callback = function(v) SilentAimPrediction.setWallCheck(v) end })
sa_sec:toggle({ type = "toggle", name = "Knocked Check", default = false, callback = function(v) SilentAimPrediction.setKnockedCheck(v) end })
sa_sec:toggle({ type = "toggle", name = "Forcefield Check", default = false, callback = function(v) SilentAimPrediction.setForcefieldCheck(v) end })
sa_sec:toggle({ type = "toggle", name = "Knife Check", default = false, callback = function(v) SilentAimPrediction.setKnifeCheck(v) end })

-- Auto Shoot
local as_sec = lt_as:column({}):section({ name = "Auto Shoot", default = true })
as_sec:toggle({ type = "toggle", name = "Enabled", default = false, callback = function(v)
    AutoFire.setEnabled(v); menuNotify("auto shoot", v and "enabled" or "disabled")
end })
as_sec:slider({ name = "Speed of Shoot", min = 1, max = 100, interval = 1, default = 10, callback = function(v) AutoFire.setSpeed(v) end })
as_sec:toggle({ type = "toggle", name = "Knock Check", default = false, callback = function(v) AutoFire.setKnockCheck(v) end })
as_sec:toggle({ type = "toggle", name = "Knife Check", default = false, callback = function(v) AutoFire.setKnifeCheck(v) end })
as_sec:toggle({ type = "toggle", name = "Forcefield Check", default = false, callback = function(v) AutoFire.setForcefieldCheck(v) end })
as_sec:toggle({ type = "toggle", name = "Wall Check", default = false, callback = function(v) AutoFire.setWallCheck(v) end })
as_sec:toggle({ type = "toggle", name = "Show Auto Shoot Button", default = false, callback = function(v)
    autoShootBtnVisible = v
    if v then buildAutoShootBtn(); if autoShootBtnGui then autoShootBtnGui.Enabled = true end
    elseif autoShootBtnGui then autoShootBtnGui.Enabled = false end
end })

-- Triggerbot
local tb_sec = lt_tb:column({}):section({ name = "Triggerbot", default = true })
local tbOn = false
local tb_enable = tb_sec:toggle({ type = "toggle", name = "Enabled", default = false, callback = function(v)
    tbOn = v
    TriggerBot.setEnabled(v); menuNotify("triggerbot", v and "enabled" or "disabled")
end })
local tb_key = IS_MOBILE and { key = nil } or tb_sec:keybind({ name = "Toggle Key", key = nil, callback = function() end })
UIS.InputBegan:Connect(function(input, gp)
    if gp then return end
    if typeof(tb_key.key) == "EnumItem" and input.KeyCode == tb_key.key then
        tb_enable.set(not tbOn)
    end
end)
tb_sec:slider({ name = "Fire Delay", min = 0, max = 1, interval = 0.01, default = 0.08, callback = function(v) TriggerBot.setFireDelay(v) end })
tb_sec:dropdown({ name = "Part", items = HitParts, default = { "head" }, multi = true, callback = function(v) TriggerBot.setHitPart(partsFromValue(v)) end })
tb_sec:dropdown({ name = "Method", items = { "Namecall", "Index", "Raycast" }, default = "Namecall", callback = function(v) TriggerBot.setMethod(v) end })
tb_sec:slider({ name = "H Prediction", min = 0, max = 1, interval = 0.001, default = 0.155, callback = function(v) TriggerBot.setHPrediction(v) end })
tb_sec:slider({ name = "V Prediction", min = 0, max = 1, interval = 0.001, default = 0.155, callback = function(v) TriggerBot.setVPrediction(v) end })
tb_sec:toggle({ type = "toggle", name = "Wallcheck", default = false, callback = function(v) TriggerBot.setWallCheck(v) end })
tb_sec:toggle({ type = "toggle", name = "Knocked Check", default = false, callback = function(v) TriggerBot.setKnockedCheck(v) end })
tb_sec:toggle({ type = "toggle", name = "Forcefield Check", default = false, callback = function(v) TriggerBot.setForcefieldCheck(v) end })
tb_sec:toggle({ type = "toggle", name = "Knife Check", default = false, callback = function(v) TriggerBot.setKnifeCheck(v) end })

-- ===== RAGE =====
window:seperator({name = "Movement"})
local rb_mv = window:tab({ name = "Movement", tabs = { "Main" } })
local rb_aa = window:tab({ name = "Anti Aim", tabs = { "Main" } })

local aa_sec = rb_aa:column({}):section({ name = "Anti Aim", default = true })
aa_sec:toggle({ type = "toggle", name = "Velocity Desync", default = false, callback = function(v) velocityDesync(v) end })
aa_sec:toggle({ type = "toggle", name = "Invisible Desync", default = false, callback = function(v) invisibleDesync(v) end })
aa_sec:toggle({ type = "toggle", name = "C Sync", default = false, callback = function(v) CSync.setEnabled(v) end })
aa_sec:dropdown({ name = "Type", items = { "Static Local", "Static Target", "Local Random", "Target Random" }, default = "Static Local", callback = function(v) CSync.setType(v) end })
aa_sec:slider({ name = "Static X", min = -50, max = 50, interval = 0.1, default = 5, callback = function(v) CSync.setStatic("X", v) end })
aa_sec:slider({ name = "Static Y", min = -50, max = 50, interval = 0.1, default = 0, callback = function(v) CSync.setStatic("Y", v) end })
aa_sec:slider({ name = "Static Z", min = -50, max = 50, interval = 0.1, default = 5, callback = function(v) CSync.setStatic("Z", v) end })
aa_sec:slider({ name = "Randomization", min = 1, max = 100, interval = 0.1, default = 5, callback = function(v) CSync.setRandom(v) end })
aa_sec:toggle({ type = "toggle", name = "Visualize", default = false, callback = function(v) CSync.setVisualize(v) end })
aa_sec:colorpicker({ name = "C-Sync Color", color = DARK_PURPLE, callback = function(c) CSync.setColor(c) end })
aa_sec:toggle({ type = "toggle", name = "Show Tracer", default = true, callback = function(v) CSync.setTracer(v) end })
aa_sec:toggle({ type = "toggle", name = "Show Character", default = false, callback = function(v) CSync.setChar(v) end })

local mv_sec = rb_mv:column({}):section({ name = "Movement", default = true })
mv_sec:toggle({ type = "toggle", name = "Fly", default = false, callback = function(v) Fly.setEnabled(v) end })
mv_sec:slider({ name = "Fly Speed", min = 1, max = 100, interval = 1, default = 50, callback = function(v) Fly.setSpeed(v) end })
mv_sec:toggle({ type = "toggle", name = "Walkspeed", default = false, callback = function(v) WalkSpeed.setEnabled(v) end })
mv_sec:slider({ name = "Walkspeed Speed", min = 1, max = 100, interval = 1, default = 16, callback = function(v) WalkSpeed.setSpeed(v) end })
mv_sec:toggle({ type = "toggle", name = "JumpPower", default = false, callback = function(v) JumpPower.setEnabled(v) end })
mv_sec:slider({ name = "JumpPower Power", min = 1, max = 100, interval = 1, default = 50, callback = function(v) JumpPower.setPower(v) end })
mv_sec:toggle({ type = "toggle", name = "Cframe", default = false, callback = function(v) CFrameSpeed.setEnabled(v) end })
mv_sec:slider({ name = "Cframe Speed", min = 1, max = 100, interval = 1, default = 100, callback = function(v) CFrameSpeed.setSpeed(v) end })

-- ===== VISUALS =====
window:seperator({name = "Visuals"})
local vis_esp = window:tab({ name = "ESP", tabs = { "Main" } })
local vis_lab = window:tab({ name = "Labels", tabs = { "Main" } })
local vis_eff = window:tab({ name = "Effects", tabs = { "Main" } })

local ESPCFG = ESP.Configuration
local function espTouch() ESP:Touch() end

local esp_col1 = vis_esp:column({})
local esp_sec = esp_col1:section({ name = "ESP", size = 0.7, default = true })
esp_sec:toggle({ type = "toggle", name = "Enabled", default = ESPCFG.Enabled, callback = function(v) ESPCFG.Enabled = v; espTouch() end })
esp_sec:toggle({ type = "toggle", name = "Team Check", default = ESPCFG.TeamCheck.Enabled, callback = function(v) ESPCFG.TeamCheck.Enabled = v; espTouch() end })
esp_sec:toggle({ type = "toggle", name = "Team Colors", default = ESPCFG.TeamCheck.UseTeamColors, callback = function(v) ESPCFG.TeamCheck.UseTeamColors = v; espTouch() end })
esp_sec:slider({ name = "Font Size", min = 8, max = 22, interval = 1, default = ESP.FontSize, callback = function(v) ESP.FontSize = v; espTouch() end })
esp_sec:slider({ name = "Update Rate", min = 0.01, max = 0.2, interval = 0.01, default = ESP.UpdateRate, callback = function(v) ESP.UpdateRate = v; espTouch() end })
esp_sec:slider({ name = "Max Distance", min = 50, max = 2000, interval = 1, default = 600, callback = function(v) ESP:SetMaxDistance(v) end })
esp_sec:slider({ name = "Update FPS", min = 30, max = 240, interval = 1, default = 60, callback = function(v) ESP:SetFrameRate(v) end })

local esp_outline = esp_col1:section({ name = "Box Outline", size = 0.7, default = true })
esp_outline:toggle({ type = "toggle", name = "Outline", default = ESPCFG.Box.Outline.Enabled, callback = function(v) ESPCFG.Box.Outline.Enabled = v; espTouch() end })
esp_outline:dropdown({ name = "Type", items = { "Full", "Corners" }, default = ESPCFG.Box.Type, callback = function(v) ESPCFG.Box.Type = v; espTouch() end })
esp_outline:dropdown({ name = "Style", items = { "Dynamic", "Static" }, default = ESPCFG.Box.Style, callback = function(v) ESPCFG.Box.Style = v; espTouch() end })
esp_outline:colorpicker({ name = "Outline Color", color = ESPCFG.Box.Outline.Color, callback = function(c) ESPCFG.Box.Outline.Color = c; espTouch() end })
esp_outline:slider({ name = "Thickness", min = 0.5, max = 6, interval = 0.1, default = ESPCFG.Box.Outline.Thickness, callback = function(v) ESPCFG.Box.Outline.Thickness = v; espTouch() end })
esp_outline:slider({ name = "Corner Length", min = 2, max = 40, interval = 1, default = ESPCFG.Box.Outline.CornerLength, callback = function(v) ESPCFG.Box.Outline.CornerLength = v; espTouch() end })

local esp_col2 = vis_esp:column({})
local esp_fill = esp_col2:section({ name = "Box Fill", size = 0.7, default = true })
esp_fill:toggle({ type = "toggle", name = "Fill", default = ESPCFG.Box.Fill.Enabled, callback = function(v) ESPCFG.Box.Fill.Enabled = v; espTouch() end })
esp_fill:colorpicker({ name = "Fill Color", color = ESPCFG.Box.Fill.Color, callback = function(c) ESPCFG.Box.Fill.Color = c; espTouch() end })
esp_fill:slider({ name = "Transparency Min", min = 0, max = 1, interval = 0.01, default = ESPCFG.Box.Fill.Transparency[1], callback = function(v) ESPCFG.Box.Fill.Transparency[1] = v; espTouch() end })
esp_fill:slider({ name = "Transparency Max", min = 0, max = 1, interval = 0.01, default = ESPCFG.Box.Fill.Transparency[2], callback = function(v) ESPCFG.Box.Fill.Transparency[2] = v; espTouch() end })
esp_fill:toggle({ type = "toggle", name = "Fill Gradient", default = ESPCFG.Box.Fill.Gradient.Enabled, callback = function(v) ESPCFG.Box.Fill.Gradient.Enabled = v; espTouch() end })
esp_fill:slider({ name = "Gradient Rotation", min = -180, max = 180, interval = 1, default = ESPCFG.Box.Fill.Gradient.Rotation, callback = function(v) ESPCFG.Box.Fill.Gradient.Rotation = v; espTouch() end })
esp_fill:colorpicker({ name = "Gradient Color 1", color = ESPCFG.Box.Fill.Gradient.Color[1], callback = function(c) ESPCFG.Box.Fill.Gradient.Color[1] = c; espTouch() end })
esp_fill:colorpicker({ name = "Gradient Color 2", color = ESPCFG.Box.Fill.Gradient.Color[2], callback = function(c) ESPCFG.Box.Fill.Gradient.Color[2] = c; espTouch() end })

local esp_glow = esp_col2:section({ name = "Glow", size = 0.7, default = true })
esp_glow:toggle({ type = "toggle", name = "Glow", default = ESPCFG.Box.Glow.Enabled, callback = function(v) ESPCFG.Box.Glow.Enabled = v; espTouch() end })
esp_glow:colorpicker({ name = "Glow Color", color = ESPCFG.Box.Glow.Color, callback = function(c) ESPCFG.Box.Glow.Color = c; espTouch() end })
esp_glow:slider({ name = "Glow Transparency", min = 0, max = 1, interval = 0.01, default = ESPCFG.Box.Glow.Transparency, callback = function(v) ESPCFG.Box.Glow.Transparency = v; espTouch() end })
esp_glow:toggle({ type = "toggle", name = "Glow Gradient", default = ESPCFG.Box.Glow.Gradient.Enabled, callback = function(v) ESPCFG.Box.Glow.Gradient.Enabled = v; espTouch() end })
esp_glow:slider({ name = "Glow Rotation", min = -180, max = 180, interval = 1, default = ESPCFG.Box.Glow.Gradient.Rotation, callback = function(v) ESPCFG.Box.Glow.Gradient.Rotation = v; espTouch() end })
esp_glow:colorpicker({ name = "Glow Gradient Color 1", color = ESPCFG.Box.Glow.Gradient.Color[1], callback = function(c) ESPCFG.Box.Glow.Gradient.Color[1] = c; espTouch() end })
esp_glow:colorpicker({ name = "Glow Gradient Color 2", color = ESPCFG.Box.Glow.Gradient.Color[2], callback = function(c) ESPCFG.Box.Glow.Gradient.Color[2] = c; espTouch() end })
esp_glow:textbox({ name = "Glow Image", default = ESPCFG.Box.Glow.Image, callback = function(text) ESPCFG.Box.Glow.Image = text; espTouch() end })

local lab_col1 = vis_lab:column({})
local lab_hb = lab_col1:section({ name = "Health Bar", size = 0.7, default = true })
lab_hb:toggle({ type = "toggle", name = "Health Bar", default = ESPCFG.HealthBar.Enabled, callback = function(v) ESPCFG.HealthBar.Enabled = v; espTouch() end })
lab_hb:dropdown({ name = "Position", items = { "Left", "Right", "Top", "Bottom" }, default = ESPCFG.HealthBar.Position, callback = function(v) ESPCFG.HealthBar.Position = v; espTouch() end })
lab_hb:toggle({ type = "toggle", name = "Animated", default = ESPCFG.HealthBar.Animated, callback = function(v) ESPCFG.HealthBar.Animated = v; espTouch() end })
lab_hb:slider({ name = "Animation Speed", min = 0.1, max = 5, interval = 0.1, default = ESPCFG.HealthBar.AnimSpeed, callback = function(v) ESPCFG.HealthBar.AnimSpeed = v; espTouch() end })
lab_hb:colorpicker({ name = "High Color", color = ESPCFG.HealthBar.Color.High, callback = function(c) ESPCFG.HealthBar.Color.High = c; espTouch() end })
lab_hb:colorpicker({ name = "Medium Color", color = ESPCFG.HealthBar.Color.Medium, callback = function(c) ESPCFG.HealthBar.Color.Medium = c; espTouch() end })
lab_hb:colorpicker({ name = "Low Color", color = ESPCFG.HealthBar.Color.Low, callback = function(c) ESPCFG.HealthBar.Color.Low = c; espTouch() end })
lab_hb:toggle({ type = "toggle", name = "Health Text", default = ESPCFG.HealthBar.Text.Enabled, callback = function(v) ESPCFG.HealthBar.Text.Enabled = v; espTouch() end })
lab_hb:colorpicker({ name = "Text Color", color = ESPCFG.HealthBar.Text.Color, callback = function(c) ESPCFG.HealthBar.Text.Color = c; espTouch() end })
lab_hb:slider({ name = "Text Transparency", min = 0, max = 1, interval = 0.01, default = ESPCFG.HealthBar.Text.Transparency, callback = function(v) ESPCFG.HealthBar.Text.Transparency = v; espTouch() end })

local lab_name = lab_col1:section({ name = "Name", size = 0.7, default = true })
lab_name:toggle({ type = "toggle", name = "Name", default = ESPCFG.Name.Enabled, callback = function(v) ESPCFG.Name.Enabled = v; espTouch() end })
lab_name:colorpicker({ name = "Name Color", color = ESPCFG.Name.Color, callback = function(c) ESPCFG.Name.Color = c; espTouch() end })
lab_name:slider({ name = "Name Transparency", min = 0, max = 1, interval = 0.01, default = ESPCFG.Name.Transparency, callback = function(v) ESPCFG.Name.Transparency = v; espTouch() end })

local lab_col2 = vis_lab:column({})
local lab_dist = lab_col2:section({ name = "Distance", size = 0.7, default = true })
lab_dist:toggle({ type = "toggle", name = "Distance", default = ESPCFG.Distance.Enabled, callback = function(v) ESPCFG.Distance.Enabled = v; espTouch() end })
lab_dist:colorpicker({ name = "Distance Color", color = ESPCFG.Distance.Color, callback = function(c) ESPCFG.Distance.Color = c; espTouch() end })
lab_dist:slider({ name = "Distance Transparency", min = 0, max = 1, interval = 0.01, default = ESPCFG.Distance.Transparency, callback = function(v) ESPCFG.Distance.Transparency = v; espTouch() end })

local lab_tool = lab_col2:section({ name = "Tool", size = 0.7, default = true })
lab_tool:toggle({ type = "toggle", name = "Tool", default = ESPCFG.Tool.Enabled, callback = function(v) ESPCFG.Tool.Enabled = v; espTouch() end })
lab_tool:colorpicker({ name = "Tool Color", color = ESPCFG.Tool.Color, callback = function(c) ESPCFG.Tool.Color = c; espTouch() end })
lab_tool:slider({ name = "Tool Transparency", min = 0, max = 1, interval = 0.01, default = ESPCFG.Tool.Transparency, callback = function(v) ESPCFG.Tool.Transparency = v; espTouch() end })
lab_tool:textbox({ name = "No Tool Text", default = ESPCFG.Tool.NoToolText, callback = function(text) ESPCFG.Tool.NoToolText = text; espTouch() end })

local lab_flags = lab_col2:section({ name = "Flags", size = 0.7, default = true })
lab_flags:toggle({ type = "toggle", name = "Flags", default = ESPCFG.Flags.Enabled, callback = function(v) ESPCFG.Flags.Enabled = v; espTouch() end })
lab_flags:slider({ name = "Flags Offset", min = -60, max = 120, interval = 1, default = ESPCFG.Flags.Offset, callback = function(v) ESPCFG.Flags.Offset = v; espTouch() end })

local eff_sec = vis_eff:column({}):section({ name = "Self Effects", default = true })
eff_sec:toggle({ type = "toggle", name = "Self Auras", default = false, callback = function(v) SelfAuras.setEnabled(v) end })
eff_sec:colorpicker({ name = "Aura Color", color = DARK_PURPLE, callback = function(c) SelfAuras.setColor(c) end })
eff_sec:toggle({ type = "toggle", name = "Angel Wings", default = false, callback = function(v) SelfAuras.setAura("Angel Wings", v) end })
eff_sec:toggle({ type = "toggle", name = "Particle Aura", default = false, callback = function(v) SelfAuras.setAura("Particle Aura", v) end })
eff_sec:toggle({ type = "toggle", name = "Earthquake", default = false, callback = function(v) SelfAuras.setAura("Earthquake", v) end })
eff_sec:toggle({ type = "toggle", name = "Halo", default = false, callback = function(v) SelfAuras.setAura("Halo", v) end })
eff_sec:toggle({ type = "toggle", name = "Saturn Ring", default = false, callback = function(v) SelfAuras.setAura("Saturn Ring", v) end })
eff_sec:toggle({ type = "toggle", name = "Self Material", default = false, callback = function(v) SelfMaterial.setEnabled(v) end })
eff_sec:colorpicker({ name = "Self Material Color", color = DARK_PURPLE, callback = function(c) SelfMaterial.setColor(c) end })
eff_sec:toggle({ type = "toggle", name = "Self Tool Material", default = false, callback = function(v) SelfToolMaterial.setEnabled(v) end })
eff_sec:colorpicker({ name = "Self Tool Material Color", color = DARK_PURPLE, callback = function(c) SelfToolMaterial.setColor(c) end })

local bt_sec = vis_eff:column({}):section({ name = "Bullet Tracers", default = true })
bt_sec:toggle({ type = "toggle", name = "Enabled", default = false, callback = function(v) BulletTracer.setEnabled(v) end })
bt_sec:colorpicker({ name = "Head Color", color = DARK_PURPLE, callback = function(c) BulletTracer.setColor(c) end })
bt_sec:colorpicker({ name = "Tail Color", color = DARK_PURPLE, callback = function(c) BulletTracer.setColor2(c) end })
bt_sec:dropdown({ name = "Texture", items = { "electro", "cool", "cum", "none" }, default = "electro", callback = function(v) BulletTracer.setTexture(v) end })
bt_sec:toggle({ type = "toggle", name = "Rainbow", default = false, callback = function(v) BulletTracer.setRainbow(v) end })
bt_sec:slider({ name = "Width", min = 0.1, max = 5, interval = 0.1, default = 1, callback = function(v) BulletTracer.setWidth(v) end })
bt_sec:slider({ name = "Duration", min = 0.5, max = 10, interval = 0.1, default = 3, callback = function(v) BulletTracer.setDuration(v) end })

-- ===== TARGET =====

local selTarget = { Player = nil }
local searchState = { query = "None" }

local tCol1 = targ_main:column({})
local ts_sec = tCol1:section({ name = "Target Search", size = 0.7, default = true })
local pNames = { "None" }
for _, p in ipairs(Players:GetPlayers()) do if p ~= LP then table.insert(pNames, p.Name) end end
ts_sec:dropdown({ name = "Select Target", items = pNames, default = "None", callback = function(v) searchState.query = v end })
ts_sec:button({ name = "Find", callback = function()
    local q = string.lower(tostring(searchState.query))
    local found
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP and string.find(string.lower(plr.Name), q, 1, true) then found = plr; break end
    end
    if found then selTarget.Player = found; menuNotify("target", "found " .. found.Name) else selTarget.Player = nil; menuNotify("target", "not found") end
end })
ts_sec:button({ name = "Clear", callback = function() selTarget.Player = nil; menuNotify("target", "cleared") end })

local tInfo = tCol1:section({ name = "Target Info", size = 0.7, default = true })
local targetHeaderLabel = tInfo:label({ name = "No target selected" })
local targetHealthLabel = tInfo:label({ name = "Health: — | Dist: —" })
local targetArmorLabel = tInfo:label({ name = "Armor: —" })
local targetStateLabel = tInfo:label({ name = "Status: —" })

task.spawn(function()
    while task.wait(0.25) do
        pcall(function()
            local p = selTarget.Player
            if p and p.Parent then
                setLabel(targetHeaderLabel, "Target selected: " .. p.Name)
                local char = p.Character
                if char then
                    local hum = char:FindFirstChildOfClass("Humanoid")
                    local myHRP = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
                    local hrp = char:FindFirstChild("HumanoidRootPart")
                    local hp = hum and math.floor(hum.Health) or 0
                    local maxHp = hum and math.floor(hum.MaxHealth) or 100
                    local dist = (myHRP and hrp) and math.floor((myHRP.Position - hrp.Position).Magnitude) or 0
                    local armorData = ArmorModule.get(p)
                    local armorCur = armorData and math.floor(armorData.current) or 0
                    local armorMax = armorData and math.floor(armorData.max) or 200
                    local status = (hp <= 0) and "Died" or (hp <= 20) and "Knocked" or "Alive"
                    setLabel(targetHealthLabel, "Health: " .. hp .. "/" .. maxHp .. " | Dist: " .. dist)
                    setLabel(targetArmorLabel, "Armor: " .. armorCur .. "/" .. armorMax)
                    setLabel(targetStateLabel, "Status: " .. status)
                else
                    setLabel(targetHealthLabel, "Health: — | Dist: —"); setLabel(targetArmorLabel, "Armor: —"); setLabel(targetStateLabel, "Status: —")
                end
            else
                setLabel(targetHeaderLabel, "No target selected"); setLabel(targetHealthLabel, "Health: — | Dist: —")
                setLabel(targetArmorLabel, "Armor: —"); setLabel(targetStateLabel, "Status: —")
            end
        end)
    end
end)

local tCol2 = targ_main:column({})
local utilSec = tCol2:section({ name = "Actions", size = 0.7, default = true })
local TargetVisuals = { autoLock = false, autoLockTarget = nil, autoLockPrevEnabled = false, highlight = false, highlightColor = WHITE, highlightInst = nil, tracer = false, tracerColor = WHITE, tracerDraw = nil, tracerDrawing = nil }
local function ensureTracerDrawing() if TargetVisuals.tracerDrawing then return TargetVisuals.tracerDrawing end; local ok, D = pcall(function() return loadstring(game:HttpGet("https://raw.githubusercontent.com/linemaster2/storage/main/Drawing.lua"))() end); if not ok or not D then return nil end; TargetVisuals.tracerDrawing = D; return D end
local function destroyTracer() if TargetVisuals.tracerDraw then pcall(function() TargetVisuals.tracerDraw:Remove() end); TargetVisuals.tracerDraw = nil end end

RunService.RenderStepped:Connect(function()
    local targetChar = selTarget.Player and selTarget.Player.Character
    if not TargetVisuals.highlight or not targetChar then
        if TargetVisuals.highlightInst then TargetVisuals.highlightInst.Enabled = false end
    else
        if not TargetVisuals.highlightInst then
            local h = Instance.new("Highlight"); h.Name = "TargetHighlight"; h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            h.FillTransparency = 0.5; h.OutlineTransparency = 0; h.Parent = CoreGui; TargetVisuals.highlightInst = h
        end
        TargetVisuals.highlightInst.Adornee = targetChar
        TargetVisuals.highlightInst.FillColor = TargetVisuals.highlightColor
        TargetVisuals.highlightInst.OutlineColor = TargetVisuals.highlightColor
        TargetVisuals.highlightInst.Enabled = true
    end
    if not TargetVisuals.tracer or not targetChar then
        if TargetVisuals.tracerDraw then TargetVisuals.tracerDraw.Visible = false end
    else
        if not TargetVisuals.tracerDraw then
            local D = ensureTracerDrawing()
            if D then destroyTracer(); local line = D.new("Line"); line.Thickness = 2; line.Transparency = 0.5; line.Visible = false; TargetVisuals.tracerDraw = line end
        end
        if TargetVisuals.tracerDraw then
            local head = targetChar:FindFirstChild("Head") or targetChar:FindFirstChild("HumanoidRootPart")
            if not head then TargetVisuals.tracerDraw.Visible = false
            else
                local sp, on = Camera:WorldToViewportPoint(head.Position)
                if not on or sp.Z <= 0 then TargetVisuals.tracerDraw.Visible = false
                else
                    local vp = Camera.ViewportSize
                    TargetVisuals.tracerDraw.From = Vector2.new(vp.X / 2, vp.Y)
                    TargetVisuals.tracerDraw.To = Vector2.new(sp.X, sp.Y)
                    TargetVisuals.tracerDraw.Color = TargetVisuals.tracerColor
                    TargetVisuals.tracerDraw.Visible = true
                end
            end
        end
    end
end)

task.spawn(function()
    while task.wait(0.2) do
        if TargetVisuals.autoLock then
            local current = selTarget.Player
            if current and current.Parent then
                if current ~= TargetVisuals.autoLockTarget then TargetVisuals.autoLockTarget = current; Aimlock.setForcedTarget(current) end
            elseif TargetVisuals.autoLockTarget ~= nil then
                TargetVisuals.autoLockTarget = nil; Aimlock.clearForcedTarget()
            end
        end
    end
end)

local spectateConn = nil
local function stopSpectate()
    if spectateConn then spectateConn:Disconnect(); spectateConn = nil end
    local cam = Workspace.CurrentCamera
    local myHum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if cam and myHum then cam.CameraSubject = myHum; cam.CameraType = Enum.CameraType.Custom end
end
local function startSpectate()
    if spectateConn then return end
    spectateConn = RunService.RenderStepped:Connect(function()
        local p = selTarget.Player
        if not p or not p.Parent then stopSpectate(); return end
        local char = p.Character; if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        local subj = (hum and hum.Health > 0) and hum or char:FindFirstChild("Head")
        if subj and Workspace.CurrentCamera.CameraSubject ~= subj then Workspace.CurrentCamera.CameraSubject = subj end
    end)
end

utilSec:toggle({ type = "toggle", name = "Auto Lock", default = false, callback = function(v)
    if v then
        if not selTarget.Player then menuNotify("auto lock", "select a target first"); return end
        TargetVisuals.autoLock = true; TargetVisuals.autoLockTarget = selTarget.Player
        TargetVisuals.autoLockPrevEnabled = Aimlock.enabled
        Aimlock.setForcedTarget(selTarget.Player)
        menuNotify("auto lock", "locked on " .. selTarget.Player.Name)
    else
        TargetVisuals.autoLock = false; TargetVisuals.autoLockTarget = nil; Aimlock.clearForcedTarget()
        if not TargetVisuals.autoLockPrevEnabled then Aimlock.setEnabled(false) end
        menuNotify("auto lock", "unlocked")
    end
end })
utilSec:toggle({ type = "toggle", name = "Highlight", default = false, callback = function(v)
    TargetVisuals.highlight = v
    if not v and TargetVisuals.highlightInst then TargetVisuals.highlightInst.Enabled = false end
end })
utilSec:colorpicker({ name = "Highlight Color", color = WHITE, callback = function(c) TargetVisuals.highlightColor = c end })
utilSec:toggle({ type = "toggle", name = "Tracer", default = false, callback = function(v)
    TargetVisuals.tracer = v
    if not v and TargetVisuals.tracerDraw then TargetVisuals.tracerDraw.Visible = false; task.delay(0.1, function() if not TargetVisuals.tracer then destroyTracer() end end) end
end })
utilSec:colorpicker({ name = "Tracer Color", color = WHITE, callback = function(c) TargetVisuals.tracerColor = c end })
utilSec:toggle({ type = "toggle", name = "Spectate", default = false, callback = function(v)
    if v then
        if not selTarget.Player then menuNotify("spectate", "select a target first"); return end
        startSpectate(); menuNotify("spectate", "watching " .. selTarget.Player.Name)
    else stopSpectate(); menuNotify("spectate", "stopped") end
end })
utilSec:button({ name = "Teleport", callback = function()
    local p = selTarget.Player; if not p or not p.Character then return end
    local myHRP = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    local tgtHRP = p.Character:FindFirstChild("HumanoidRootPart")
    if not myHRP or not tgtHRP then return end
    myHRP.CFrame = CFrame.new(tgtHRP.Position + tgtHRP.CFrame.LookVector * -3)
    menuNotify("teleport", "to " .. p.Name)
end })
utilSec:toggle({ type = "toggle", name = "Fling", default = false, callback = function(v)
    if v then
        if not selTarget.Player then Fling.setTargetName(nil); menuNotify("fling", "select a target first"); return end
        Fling.setTargetName(selTarget.Player.Name); Fling.setEnabled(true); menuNotify("fling", "enabled on " .. selTarget.Player.Name)
    else Fling.setEnabled(false); menuNotify("fling", "disabled") end
end })

-- ===== MISC =====
local ak_sec = tCol2:section({ name = "Auto Kill", size = 0.7, default = true })
local akOn = false
local ak_enable = ak_sec:toggle({ type = "toggle", name = "Auto Kill", default = false, callback = function(v)
    akOn = v
    if v then
        if not selTarget.Player then
            menuNotify("auto kill", "select a target first")
            ak_enable.set(false)
            return
        end
        AutoKill.setTargetName(selTarget.Player.Name)
        AutoKill.setEnabled(true)
        menuNotify("auto kill", "laying on " .. selTarget.Player.Name)
    else
        AutoKill.setEnabled(false)
        menuNotify("auto kill", "disabled")
    end
end })
ak_sec:dropdown({ name = "Weapon", items = { "Katana", "USP" }, default = "Katana", callback = function(v) AutoKill.setWeapon(v) end })
ak_sec:slider({ name = "Lay Offset", min = 0, max = 8, interval = 0.1, default = 2.5, callback = function(v) AutoKill.setLayOffset(v) end })
ak_sec:slider({ name = "Predict", min = 0, max = 0.3, interval = 0.01, default = 0.05, callback = function(v) AutoKill.setPredict(v) end })
ak_sec:slider({ name = "Click Speed", min = 0.005, max = 0.2, interval = 0.001, default = 0.02, callback = function(v) AutoKill.setClickDelay(v) end })
ak_sec:toggle({ type = "toggle", name = "Sleep Pose", default = true, callback = function(v) AutoKill.setSleepPose(v) end })
ak_sec:toggle({ type = "toggle", name = "Instant Stomp", default = true, callback = function(v) AutoKill.setAutoStomp(v) end })

task.spawn(function()
    while task.wait(0.5) do
        if akOn and selTarget.Player then AutoKill.setTargetName(selTarget.Player.Name) end
    end
end)

window:seperator({name = "Misc"})
local misc_m = window:tab({ name = "Misc", tabs = { "Main" } })
local misc_a = window:tab({ name = "Animations", tabs = { "Main" } })
local misc_ab = window:tab({ name = "Auto Buy", tabs = { "Main" } })
local misc_hs = window:tab({ name = "Hit Sounds", tabs = { "Main" } })
local misc_wl = window:tab({ name = "Whitelist", tabs = { "Main" } })
local wl_sec = misc_wl:column({}):section({ name = "Whitelist", default = true })
local wlDrop = wl_sec:dropdown({ name = "Whitelisted Players", items = wlPlayerNames(), default = {}, multi = true, callback = function(v)
    WL.whitelist = namesFrom(v)
end })
wl_sec:button({ name = "Refresh Players", callback = function() wlDrop.refresh_options(wlPlayerNames()) end })
wl_sec:button({ name = "Clear Whitelist", callback = function()
    WL.whitelist = {}
    pcall(function() wlDrop.set({}) end)
end })

local bl_sec = misc_wl:column({}):section({ name = "Blacklist", default = true })
local blDrop = bl_sec:dropdown({ name = "Blacklisted Players", items = wlPlayerNames(), default = {}, multi = true, callback = function(v)
    WL.blacklist = namesFrom(v)
end })
bl_sec:button({ name = "Refresh Players", callback = function() blDrop.refresh_options(wlPlayerNames()) end })
bl_sec:button({ name = "Clear Blacklist", callback = function()
    WL.blacklist = {}
    pcall(function() blDrop.set({}) end)
end })

Players.PlayerAdded:Connect(function()
    wlDrop.refresh_options(wlPlayerNames())
    blDrop.refresh_options(wlPlayerNames())
end)
Players.PlayerRemoving:Connect(function(p)
    WL.whitelist[p.Name] = nil
    WL.blacklist[p.Name] = nil
    wlDrop.refresh_options(wlPlayerNames())
    blDrop.refresh_options(wlPlayerNames())
end)

local m_sec = misc_m:column({}):section({ name = "Misc", default = true })
m_sec:toggle({ type = "toggle", name = "Rapid Fire", default = false, callback = function(v) RapidFire.setEnabled(v) end })
m_sec:slider({ name = "Fire Rate", min = 0.005, max = 1, interval = 0.001, default = 0.015, callback = function(v) RapidFire.setFireRate(v) end })
m_sec:button({ name = "Macro", callback = function()
    local ok = pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/nexoralua-maker/Stateview-prison-script-/main/Macro"))() end)
    menuNotify("macro", ok and "loaded" or "failed to load")
end })
m_sec:button({ name = "No Slow", callback = function()
    if _G.__NO_SLOW_ACTIVE then menuNotify("no slow", "already active"); return end
    local ok, err = pcall(function()
        local mt = getrawmetatable(game); if not mt then error("no metatable") end
        local backup; backup = hookfunction(mt.__newindex, newcclosure(function(self, key, value)
            if key == "WalkSpeed" and type(value) == "number" and value < 16 then value = 16 end
            return backup(self, key, value)
        end))
    end)
    if ok then _G.__NO_SLOW_ACTIVE = true; menuNotify("no slow", "enabled") else menuNotify("no slow", "failed: " .. tostring(err)) end
end })
m_sec:button({ name = "No Jump Cooldown", callback = function()
    if _G.__NO_JUMP_CD_ACTIVE then menuNotify("no jump cooldown", "already active"); return end
    if type(hookfunction) ~= "function" then menuNotify("no jump cooldown", "hookfunction not supported"); return end
    local ok, err = pcall(function()
        local originalWait; originalWait = hookfunction(wait, newcclosure(function(seconds) return originalWait(0) end))
    end)
    if ok then _G.__NO_JUMP_CD_ACTIVE = true; menuNotify("no jump cooldown", "enabled") else menuNotify("no jump cooldown", "failed: " .. tostring(err)) end
end })
m_sec:toggle({ type = "toggle", name = "Anti Mod", default = false, callback = function(v) AntiMod.setEnabled(v) end })
m_sec:toggle({ type = "toggle", name = "Chatlogs", default = false, callback = function(v)
    local ok = pcall(function() game:GetService("TextChatService").ChatWindowConfiguration.Enabled = v end)
    menuNotify("chatlogs", ok and (v and "enabled" or "disabled") or "failed")
end })
m_sec:toggle({ type = "toggle", name = "Auto Reload", default = false, callback = function(v) AutoReloadState.Enabled = v end })
m_sec:toggle({ type = "toggle", name = "Anti Stomp", default = false, callback = function(v) AntiStompState.Enabled = v end })
m_sec:toggle({ type = "toggle", name = "Auto Stomp", default = false, callback = function(v) StompState.Enabled = v end })
m_sec:dropdown({ name = "Stomp Mode", items = { "normal", "rapid" }, default = "normal", callback = function(v) StompState.Mode = v end })

m_sec:toggle({ type = "toggle", name = "Turn off all Notifications", default = false, callback = function(v) notificationsOff = v end })

local a_sec = misc_a:column({}):section({ name = "Fake Animations", default = true })
a_sec:toggle({ type = "toggle", name = "Enable", default = false, callback = function(v) FakeAnims.setEnabled(v); menuNotify("fake anims", v and "enabled" or "disabled") end })
local presetNames = {}
for name in pairs(FakeAnims.Packages) do table.insert(presetNames, name) end
table.sort(presetNames)
if #presetNames > 0 then
    a_sec:dropdown({ name = "Package", items = presetNames, default = presetNames[1], callback = function(v) FakeAnims.applyPackage(v); menuNotify("animations", v) end })
end
a_sec:button({ name = "Reset to Default", callback = function() FakeAnims.reset(); menuNotify("animations", "reset to defaults") end })
a_sec:label({ name = "Per-Slot Animation" })
local slotOrder = { "Idle1", "Walk", "Run", "Swim", "SwimIdle", "Jump", "Fall", "Climb" }
local slotLabels = { Idle1="Idle", Walk="Walk", Run="Run", Swim="Swim", SwimIdle="Swim Idle", Jump="Jump", Fall="Fall", Climb="Climb" }
for _, slot in ipairs(slotOrder) do
    a_sec:dropdown({ name = slotLabels[slot], items = presetNames, default = presetNames[1], callback = function(v)
        local pkg = FakeAnims.Packages[v]
        if pkg and pkg[slot] then FakeAnims.setSlot(slot, pkg[slot]) end
    end })
end

local ab_sec = misc_ab:column({}):section({ name = "Auto Buy", default = true })
-- names match the pads in workspace.MAP.Pads
-- walks you to the pad, fires its ClickDetector, then walks you back
local function buyNow(name)
    if not name then return end
    task.spawn(function()
        local ok, err = buyAt(name)
        menuNotify("buy", ok and ("bought " .. name) or ("failed: " .. tostring(err)))
    end)
end

AutoBuyState.SelectedFood = "[Pizza]"
AutoBuyState.SelectedArmor = "[Medium Armor]"
AutoBuyState.SelectedGun = "[Silencer]"

ab_sec:toggle({ type = "toggle", name = "Auto Buy Food", default = false, callback = function(v) AutoBuyState.AutoFood = v end })
ab_sec:dropdown({ name = "Food Type", items = { "[Pizza]", "[Super Pizza] - 5 Stomps", "[Sauce] - 5 Stomps", "[Donut]" }, default = "[Pizza]", callback = function(v)
    AutoBuyState.SelectedFood = v
end })
ab_sec:button({ name = "Buy Food", callback = function() buyNow(AutoBuyState.SelectedFood) end })

ab_sec:toggle({ type = "toggle", name = "Auto Buy Armor", default = false, callback = function(v) AutoBuyState.AutoArmor = v end })
ab_sec:dropdown({ name = "Armor Type", items = { "[Medium Armor]", "[Super Armor] - 10 Stomps" }, default = "[Medium Armor]", callback = function(v)
    AutoBuyState.SelectedArmor = v
end })
ab_sec:button({ name = "Buy Armor", callback = function() buyNow(AutoBuyState.SelectedArmor) end })

ab_sec:toggle({ type = "toggle", name = "Auto Buy Guns", default = false, callback = function(v) AutoBuyState.AutoGun = v end })
ab_sec:dropdown({ name = "Gun Types", items = { "[Silencer]", "[USP]", "[Tactical Shotgun]" }, default = "[Silencer]", callback = function(v)
    AutoBuyState.SelectedGun = v
end })
ab_sec:button({ name = "Buy Gun", callback = function() buyNow(AutoBuyState.SelectedGun) end })

local hs_sec = misc_hs:column({}):section({ name = "Hit Sounds", default = true })
hs_sec:toggle({ type = "toggle", name = "Enable", default = false, callback = function(v) HitSounds.SetEnabled(v) end })
hs_sec:dropdown({ name = "Sounds", items = { "Call of Duty", "Bubble", "Error", "Lazer", "Pop", "OSU", "Neverlose", "Bameware", "Hitmarker", "skeet", "Rust", "Bow Hit", "Bow", "TF2 Hitsound", "TF2 Critical" }, default = "Hitmarker", callback = function(v) HitSounds.SetSound(v) end })
hs_sec:slider({ name = "Volume", min = 0, max = 10, interval = 0.1, default = 5, callback = function(v) HitSounds.SetVolume(v) end })

local aa_col = misc_m:column({})

local aa_sec = aa_col:section({ name = "Anti Aim", default = true })
local aa_last = aa_sec:label({ name = "Last Sent: -" })
AntiAim.setLabel({ Set = function(_, t) setLabel(aa_last, t) end })
aa_sec:toggle({ type = "toggle", name = "Anti Aim Viewer", default = false, callback = function(v)
    local ok = AntiAim.setEnabled(v)
    if v and not ok then menuNotify("anti aim", "executor does not expose namecall hook")
    else menuNotify("anti aim", v and "active" or "off") end
end })
aa_sec:dropdown({ name = "Send Position", items = { "Mouse", "Camera" }, default = "Mouse", callback = function(v) AntiAim.setMode(v) end })
aa_sec:toggle({ type = "toggle", name = "Aim Viewer", default = false, callback = function(v) AimViewer.setEnabled(v) end })

-- Aim Viewer player selector
local aimviewDropdown = aa_sec:dropdown({
    name = "Pick a Player to Aimview",
    items = {},
    default = {},
    multi = true,
    callback = function(v)
        AimViewer.setWhitelist(namesFrom(v))
    end
})

-- Refresh player list periodically
task.spawn(function()
    while task.wait(1) do
        local names = {}
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LP then table.insert(names, plr.Name) end
        end
        pcall(function() aimviewDropdown.refresh_options(names) end)
    end
end)

aa_sec:toggle({ type = "toggle", name = "Aimview All", default = false, callback = function(v) 
    AimViewer.setAimviewAll(v) 
end })

local sn_sec = aa_col:section({ name = "Staff Notifier", default = true })
sn_sec:toggle({ type = "toggle", name = "Staff Notifier", default = false, callback = function(v)
    StaffNotifier.setEnabled(v)
    menuNotify("staff notifier", v and "enabled" or "disabled")
end })
sn_sec:toggle({ type = "toggle", name = "Remind", default = true, callback = function(v) StaffNotifier.setRemind(v) end })
sn_sec:slider({ name = "Remind Interval", min = 5, max = 300, interval = 1, default = 15, callback = function(v) StaffNotifier.setRemindInterval(v) end })
sn_sec:textbox({ name = "Group Ids", default = "1072210610, 15357285", callback = function(text) StaffNotifier.setGroups(text) end })
sn_sec:button({ name = "Check Now", callback = function()
    StaffNotifier.checkNow()
    menuNotify("staff notifier", "scanning players")
end })


-- ===== CONFIGS (Milenium's built-in Settings tab) =====
window:seperator({name = "Settings"})
local cfg_tab = window:tab({name = "Configs", tabs = {"Main"}})
local cfg_sec = cfg_tab:column({}):section({name = "Configs", default = true})

local cfgFolder = library.directory .. "/configs"
local autoloadPath = library.directory .. "/autoload.txt"
pcall(function() makefolder(cfgFolder) end)

local function cfgPath(name) return cfgFolder .. "/" .. name .. ".cfg" end

local function listConfigs()
    local out = {}
    pcall(function()
        for _, file in ipairs(listfiles(cfgFolder)) do
            local n = file:match("([^/\\]+)%.cfg$")
            if n then table.insert(out, n) end
        end
    end)
    table.sort(out)
    if #out == 0 then out = { "None" } end
    return out
end

local selectedConfig = nil
local typedName = ""
local cfgDrop = cfg_sec:dropdown({ name = "Saved Configs", items = listConfigs(), default = "None", callback = function(v)
    selectedConfig = (v ~= "None") and v or nil
end })
cfg_sec:textbox({ name = "Config Name", placeholder = "type a name...", callback = function(v) typedName = v end })

local function refreshList() cfgDrop.refresh_options(listConfigs()) end

cfg_sec:button({ name = "Save", callback = function()
    local name = (typedName ~= "" and typedName) or selectedConfig
    if not name then menuNotify("config", "pick or type a name"); return end
    writefile(cfgPath(name), library:get_config())
    selectedConfig = name
    refreshList()
    menuNotify("config", "saved " .. name)
end })
cfg_sec:button({ name = "Load", callback = function()
    if not selectedConfig or not isfile(cfgPath(selectedConfig)) then menuNotify("config", "no config selected"); return end
    library:load_config(readfile(cfgPath(selectedConfig)))
    menuNotify("config", "loaded " .. selectedConfig)
end })
cfg_sec:button({ name = "AutoLoad Config", callback = function()
    if not selectedConfig then menuNotify("autoload", "select a config first"); return end
    writefile(autoloadPath, selectedConfig)
    menuNotify("autoload", selectedConfig .. " will load on start")
end })
cfg_sec:button({ name = "Clear AutoLoad", callback = function()
    writefile(autoloadPath, "")
    menuNotify("autoload", "autoload cleared")
end })
cfg_sec:button({ name = "Delete", callback = function()
    if not selectedConfig or not isfile(cfgPath(selectedConfig)) then menuNotify("config", "no config selected"); return end
    delfile(cfgPath(selectedConfig))
    menuNotify("config", "deleted " .. selectedConfig)
    selectedConfig = nil
    refreshList()
end })

if not IS_MOBILE then
cfg_sec:keybind({ name = "Menu Bind", key = Enum.KeyCode.T, callback = function(bool) window.toggle_menu(bool) end, default = true })
end
cfg_sec:colorpicker({ name = "Menu Accent", color = Color3.fromRGB(155, 150, 219), callback = function(c) library:update_theme("accent", c) end })

-- load autoload config on start
pcall(function()
    if isfile(autoloadPath) then
        local name = readfile(autoloadPath)
        if name and name ~= "" and isfile(cfgPath(name)) then
            library:load_config(readfile(cfgPath(name)))
            menuNotify("autoload", "loaded " .. name)
        end
    end
end)


menuNotify("nebula.tech", "loaded")

-- fit each section box to its rows (with a little space under the last row)
local function fitSection(sec)
    if not sec or not sec.items or not sec.items.outline or not sec.items.elements then return end
    local h = sec.items.elements.AbsoluteSize.Y
    if h <= 0 then return end
    sec.items.outline.Size = UDim2.new(1, 0, 0, h + 50)
end
local fitList = {
    esp_sec, esp_outline, esp_fill, esp_glow,
    lab_hb, lab_name, lab_dist, lab_tool, lab_flags,
    ts_sec, tInfo, utilSec, ak_sec,
    aa_sec, sn_sec,
}
task.spawn(function()
    task.wait(0.5)
    for _ = 1, 4 do
        for _, sec in ipairs(fitList) do pcall(fitSection, sec) end
        task.wait(0.3)
    end
end)

-- ===== MOBILE ONLY =====
if IS_MOBILE then
    local mgui = Instance.new("ScreenGui")
    mgui.Name = "nebula_mobile"; mgui.ResetOnSpawn = false; mgui.IgnoreGuiInset = true; mgui.DisplayOrder = 1000; mgui.Parent = CoreGui

    local tbtn = Instance.new("TextButton")
    tbtn.Size = UDim2.new(0, 86, 0, 86)
    tbtn.AnchorPoint = Vector2.new(0, 0.5)
    tbtn.Position = UDim2.new(0, 16, 0.5, 0)
    tbtn.BackgroundTransparency = 1
    tbtn.BorderSizePixel = 0
    tbtn.AutoButtonColor = false
    tbtn.Text = ""
    tbtn.Active = true
    tbtn.Draggable = true
    tbtn.Parent = mgui

    local ticon = Instance.new("ImageLabel")
    ticon.Size = UDim2.new(1, 0, 1, 0)
    ticon.BackgroundTransparency = 1
    ticon.Image = ICON_ID
    ticon.ScaleType = Enum.ScaleType.Fit
    ticon.Parent = tbtn

    local dragging, moved, dragStart, startPos = false, false, nil, nil
    tbtn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true; moved = false
            dragStart = input.Position; startPos = tbtn.Position
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
            local d = input.Position - dragStart
            if d.Magnitude > 6 then moved = true end
            tbtn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            if dragging and not moved then
                window.toggle_menu(not library["items"].Enabled)
            end
            dragging = false
        end
    end)

    local lockBtn = Instance.new("TextButton")
    lockBtn.Size = UDim2.new(0, 90, 0, 90)
    lockBtn.Position = UDim2.new(0, 16, 0.5, 40)
    lockBtn.BackgroundColor3 = Color3.fromRGB(14, 14, 16)
    lockBtn.BackgroundTransparency = 0.5
    lockBtn.BorderSizePixel = 0
    lockBtn.AutoButtonColor = false
    lockBtn.Text = "◉"
    lockBtn.Font = Enum.Font.GothamBold
    lockBtn.TextSize = 42
    lockBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    lockBtn.Active = true
    lockBtn.Draggable = true
    lockBtn.Parent = mgui
    Instance.new("UICorner", lockBtn).CornerRadius = UDim.new(1, 0)
    local lstroke = Instance.new("UIStroke", lockBtn)
    lstroke.Color = Color3.fromRGB(177, 156, 255); lstroke.Thickness = 1; lstroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    lockBtn.MouseButton1Click:Connect(function()
        Aimlock.setEnabled(not Aimlock.enabled)
        menuNotify("target aim", Aimlock.enabled and "enabled" or "disabled")
    end)
    RunService.RenderStepped:Connect(function()
        lockBtn.BackgroundTransparency = Aimlock.enabled and 0.1 or 0.5
        lockBtn.TextTransparency = Aimlock.enabled and 0 or 0.45
    end)
end
