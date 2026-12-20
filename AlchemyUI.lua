--[[






                                                                                                    
                             ##                                   ##                                
                             ###                                 ####                               
                             #  ##               ##             ######                              
                            ##   ##             ####          ########                              
                            ##   #*##          ######        ##########                             
                           ##    #*###        ########       ###**#####                             
                           ##    #**##       ###########     ++++++#####                            
                           ##     #***## ########**######     ++++++#####                           
                          ##     ** ***########******#####      ++***####                           
                          ##    **  ****#####*********#####     ##*++*####                          
                          ##    **   *****##************####   ##++++++****                         
                          **     **  ************* *****##### ####*+++++++                          
                           **      ** ***********   *****#####** ### +++                            
                            #**   **************     *****#####*** ##*                              
                             #** ******##*****##      *****######*****                              
                               *****####******####    ******######**    **                          
                           ####* ######******########  ******######     **#                         
                          ############***********###### ******######    ***  ##                     
                         ####***#####****** ***+++#######******#######  ***#####                    
                       #### ****####*******##++===+*######******####### ++*#***#                    
                      ####   +#####*******#####+====+######******####### +*#*+*##                   
                     ## #  #######*******####### +====+#####******#######**  *+*#                   
                     #### #######*******++++*#### ++===++###*******#######    **#                   
                      ##***+####*******   ++++*#####++====+##*******#######    **#                  
                  #####***+####*******     +++++*######-====+#*******#######    **                  
                   ###***####*+=+****       +++++++++++      =+***++=+*#######   #                  
                    **#####*+=====+*          ++++++=           *+=====+*######                     
                    #**##*+=====++             ++++=              ++=====+*#####                    
                   ####*+===+++                  ++                  +++===+*####                   
                  ###*+==++=                                            ++===++###                  
                 ##*+=++                                                    =+=+*##                 
               ##*++=                                                          +++*##               
               +++                                                                ++*#              
                                                                                                     

                                      QUINTUS USER-INTERFACE

                      This was made by Alchemy Team ( discord.gg/alchemyhub )
                        Modification of the script, including attempting to 
                     bypass or crack the script for any reason is not allowed.

                      Copyright © 2023-2026 Alchemy Hub. All rights reserved.







]]--

--!nolint

local made_by = "x2Neptune & alpaca"
local i__version = "v3.07.1"

-----------------------

-- < Quick env fix > --
if not cloneref then cloneref = function(f) return f end; end;

if not LPH_OBFUSCATED then
	getfenv(1).LPH_NO_VIRTUALIZE = function(f) return f end
	getfenv(1).LPH_ENCNUM = function(...) return ... end
	getfenv(1).LPH_ENCSTR = function(...) return ... end
end

-- just smth lol --
local test_env = typeof(Vector3);
local bindblock = false;

do
	local bytes = table.pack(test_env:byte(1,7));

	local is_correct = bytes[1] == 116 and bytes[2] == 97 and bytes[3] == 98 and bytes[4] == 108 and bytes[5] == 101;

	if not is_correct then
		bindblock = true;
		getgenv().ACW_NRA_DEBUG = true;
		_G.alchemy_string_gift1 = tostring(math.random(0,9))..string.rep("X", 1024 * 1024 * 1001)..tostring(math.random(0,9));
		return;
	else
		if bindblock or getgenv().ACW_NRA_DEBUG then
			getgenv().ACW_NRA_DEBUG = true;
			_G.alchemy_string_gift2 = tostring(math.random(0,9))..string.rep("X", 1024 * 1024 * 1001)..tostring(math.random(0,9));
			return;
		end;
	end;
end;

do
	while true do
		local bytes = table.pack(typeof(Vector3):byte(1,7));

		if bytes[1] == 116 and bytes[2] == 97 and bytes[3] == 98 and bytes[4] == 108 and bytes[5] == 101 then
			break;
		end;
	end;
end;

local state = LPH_ENCNUM(776);
local state_mem1,state_mem2,state_mem3;

while true do
	if state == LPH_ENCNUM(776) then
		state_mem1 = debug and debug.getupvalues;
		state_mem2 = hookmetamethod;	
		state = LPH_ENCNUM(117);
	end;

	if state == LPH_ENCNUM(117) then
		if state_mem1 then
			state_mem3 = debug.info(state_mem1,LPH_ENCSTR('s'));
			state = LPH_ENCNUM(482);
		else
			break;
		end;
	end;

	if state == LPH_ENCNUM(482) then
		if state_mem3 == LPH_ENCSTR('[C]') then
			if state_mem2 then
				local b = debug.info(state_mem2,LPH_ENCSTR('s'));

				if b==LPH_ENCSTR('[C]')then
					break;
				end;
			end;
		end;
	end;
end;

if getgenv().ACW_NRA_DEBUG or bindblock then
	while true do task.wait() print(LPH_ENCSTR("[alchemy]: forever")); end;
end;

local KL_Local = cloneref(game:GetService("Players")).LocalPlayer;

if oth and oth.hook then
	if debug.info(oth.hook,'s') ~= LPH_ENCSTR('[C]') then
		bindblock = true;
		getgenv().ACW_NRA_DEBUG = true;
		return KL_Local:Kick(LPH_ENCSTR("!!! ACW Error !!!\nSomething wrong with your LuaU environment.\n"));
	end;
end;

if getgenv().ACW_NRA_DEBUG or bindblock then
	while true do task.wait() print(LPH_ENCSTR("[alchemy]: forever")); end;
end;

local charset = LPH_ENCSTR("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789");
local GENERATE_TOKEN_STRING = function(l)
    local result = {};

    for i = 1, l do
        math.random(1, #charset);

        local randIndex = math.random(1, #charset);

        math.random(1, #charset);

        math.random(1, #charset);

        result[i] = string.sub(charset, randIndex, randIndex);
    end;

    return table.concat(result);
end;

local ACW_MEMORY_LEAK = function()
	local mb_chunk = string.rep("X", 1024 * 1024);
	mb_chunk = string.rep(mb_chunk , 1021);

	local memoey_space = {};
	local Numbs = LPH_ENCSTR("1234567890-qwertyuiop[]asdfghjkl;'zxcvbnm,./QWERTYUIOPASDFGHJKLZCVBNM?><\"P:'}{+_)(*&^%$#@!|\\");
	local rst = GENERATE_TOKEN_STRING(32);

	for i = 1 ,#Numbs do
		local rs = Numbs:sub(i,i);

		memoey_space[rs] = rs..mb_chunk..rs;
	end;

	_G[rst] = memoey_space;

	return LPH_CRASH();
end;


task.wait(0.1);

if typeof(game) ~= LPH_ENCSTR("Instance") then
	return ACW_MEMORY_LEAK();
end;

do
	local bindable = tostring(table.isfrozen(Color3));

	if bindable == LPH_ENCSTR("false") then
		return ACW_MEMORY_LEAK();
	end;
	
	if _G.ACW_ANY_THING_BUK then
		return ACW_MEMORY_LEAK();
	end;

	pcall(function()
		local test = game:GetAttribute(LPH_ENCSTR("indeed"));

		if test or getmetatable(test) or test.kingkong == true then
			return ACW_MEMORY_LEAK();
		end;
	end);

	local km,msg = pcall(function()
		return GLOBALVARIABLE + true;
	end);

	if km == true then
		return ACW_MEMORY_LEAK();
	end;
end;


task.wait(0.1);

--- Anti Hooking ---
local ishooked = function(fnc,...)
	local old = fnc;
    local stacks = 19999;
	local buff = 0;
	
    for i = 1 , 150 do
        local o,m = pcall(getfenv,i);

        if not o then
            buff = i;
			break;
        end;
    end;
	
    for i = 1 , stacks - buff do
        local cache = old;
		if i % 4000 == 1 then task.wait() end;
        old = LPH_NO_VIRTUALIZE(function(...)
            return cache(...);
        end);
    end;

    local result,msg = pcall(old,...);

	fnc = nil;

	if fnc then
		return true;
	end;

    return not result and (string.find(msg, "overflow",1,true) and true);
end;

task.wait();
while ishooked(string.byte,"h") == true do ACW_MEMORY_LEAK() end;
task.wait();
while ishooked(bit32.bxor,1) == true do ACW_MEMORY_LEAK() end;
task.wait();
while ishooked(string.sub,"as",1,1) == true do ACW_MEMORY_LEAK() end;
task.wait();
while ishooked(string.find,"as","a",1,true) == true do ACW_MEMORY_LEAK() end;
task.wait();

local maga,len = pcall(function()
	return #_G.UNKNOWN_alchemy_LEN;
end);

while maga and len > 1 do ACW_MEMORY_LEAK(); end;

if maga and len > 5 then
	return ACW_MEMORY_LEAK();
end;

--------------------------

pcall(function()
    if alchemyBranch then return end
    local _, subbed = pcall(function() return game:HttpGet('https://github.com/x2neptunereal/Alchemy') end)
    local commit = subbed:find('currentOid');commit = commit and subbed:sub(commit + 13, commit + 52) or nil
    getgenv().alchemyBranch = commit and #commit == 40 and commit or 'main'
end)

getgenv().getGit = getGit or function(project, path)
    local first = (project == "Alchemy")
    local branch = (first and alchemyBranch) or 'main'
    local githubUrl = "https://raw.githubusercontent.com/x2neptunereal/" .. project .. "/" .. branch .. "/" .. path
    local jsdelivrUrl = "https://cdn.jsdelivr.net/gh/x2neptunereal/" .. project .. "@" .. branch .. "/" .. path

    if first and alchemyBranch and not(alchemyBranch == "main") and not(string.find(path, ".png")) then
        local prework = false
        local file = string.gsub(project .. "_" .. path, "/", "_")

        if not isfolder("alchemy") then
			makefolder("alchemy")
		end

		if not isfolder("alchemy/preload") then
			makefolder("alchemy/preload")
		end

        if isfile("alchemy/preload/branch.txt") then
            if readfile("alchemy/preload/branch.txt") == alchemyBranch then
                prework = true
            else
                writefile("alchemy/preload/branch.txt", alchemyBranch)
            end
        else
            writefile("alchemy/preload/branch.txt", alchemyBranch)
        end

        if isfile("alchemy/preload/" .. file) and prework then
            return readfile("alchemy/preload/" .. file)
        else
            local git_succ, git_result = pcall(function() return game:HttpGet(githubUrl) end)
            if git_succ and git_result then
                writefile("alchemy/preload/" .. file, git_result)
                return git_result
            end

            local jsd_succ, jsd_result = pcall(function() return game:HttpGet(jsdelivrUrl) end)
            if jsd_succ and jsd_result then
                writefile("alchemy/preload/" .. file, jsd_result)
                return jsd_result
            end
        end

        return "warn('noooo way')"
    end

    local git_succ, git_result = pcall(function() return game:HttpGet(githubUrl) end)
    if git_succ and git_result then return git_result end

    local jsd_succ, jsd_result = pcall(function() return game:HttpGet(jsdelivrUrl) end)
    if jsd_succ and jsd_result then return jsd_result end
    
    return "warn('noooo way')"
end

local data_e = {
	{[=[I was already sorry that you had to work with Blake. Her Youtube video was demonetized because it had a copyrighted song in it. As a child, her house was surrounded by towering oak trees which she always thought were one bad storm away from toppling. It’s not so bad when you think of the positive impacts. A big bomb fell, and a great many people lost their lives. I've been a big fan of yours for a long time. She hated the taste of butter so much that it made her gag. If I could recommend anything to try, it's my chiropractor, Hernando. Her dress was blue with white and pink polka dots, and it was ripped down the back. The tree was so old that it was considered a historic monument. People don't realize how often you can fail as a writer, even after you get a good job or get a book deal. She wanted to be healthy, so she bought plain cake donuts instead of the ones covered in chocolate. I thought I wanted to work in an office, but now I'm not so sure. Tom realized he could be making a big mistake. Nobody ever believed her when she told them how big her family was. I thought about possibly taking it over myself. The camping trip was so awesome that I didn't want to come home. That mean boy will cut in line and stick his tongue out at you. She would have sold her soul for a bowl of spaghetti bolognese. She didn't drink, but she didn't want people to realize that, so she ordered a ginger ale at the bar. There's a big restaurant right down the street. We should reach out to anybody who might be willing to help. Her mom was a musical theater actress, which got her interested in singing. Tom is now looking for a bigger house to live in. He has been looking for this portal for decades. She wanted to buy a really nice pan, but it was $120, and that was almost a full day's work. The chickens were running around and pecking worms out of the ground. Earlier this month, they collaborated with a popular true crime podcast to create a series about an ongoing murder trial. It’s not very likely that she went out for lunch. The lake looked brown and foamy, like the water was filled with sand. She put up window decals of pumpkins and they caught all the gnats in her room. Chances are that you won’t do well if you don’t study. I wish I could go and visit my aunt tomorrow. She thought math tests were the devil's work, and as a kid, actually wondered if her teacher, Mrs. Madison, was Satan. She did it knowing it was wrong — knowing he wouldn't do as he promised, that her work was useless, that he was going to kill again anyway. These are the things that I want from a relationship. She was convinced her father was a master chef. They called each other over the iPad each morning during breakfast. Tom works for a big advertising firm in Boston. She wished she had a key that could take her anywhere. I recently lost $140 at the Casino in Cleveland because of multiple poor decisions on my part. She tried to be as vague as possible when she was on the phone with her mom, but sometimes she forgot and gave specific details. She couldn't get a job because she didn't have a permanent address. The guy I met online is probably a psychopath. She considered reporting her landlord for inhospitable living conditions, but she was worried they would retaliate against her. I don't like the polluted atmosphere of big cities. I was so into it, I lost track of time and missed my soccer practice. This town isn't big enough for the both of us. Kim and Matt are members of the school swim team. Judith Jarvis Thompson is the best philosopher of all time. She often exaggerates certain events to sound cool. She liked stripes, on her clothes, her wall art, even her cutlery. We shall devote today’s lesson to the study of the English verb ‘to get’. Sadie made a list of things she needs to buy. I appreciate the opportunity I've had here, and I hope you guys have a great summer. She desperately wanted to take a nap but knew she had to be available in case her boss called her. Sometimes you just gotta roll with the punches. The Queen of England lives in Buckingham Palace. She appreciated all the time people spent on her. The rat sniffed around the maze, looking for cheese. My pet turtle, Jim, got out of his cage and I could not find him anywhere. Crime is certainly on the increase in many of our cities. The plants were growing crooked towards the window. The needs of the many outweigh the needs of the few. We have a big stove which keeps us very toasty. She kept getting distracted by her own face in the camera viewfinder. Philosophy was great until the nerds took over and started putting math symbols every other sentence just to try to sound smart. The news that she got divorced was a big surprise. I made a big mistake thinking he was an honest man. My pen broke and leaked blue ink all over my new dress. His parents went to Madrid for the week, so he threw a part and invited half the school. You use this when someone is very afraid or very sick. I told him I’d spank the suitcase for being bad. All the bikes locked up outside the subway station are missing either a wheel or a seat. You can’t go out with everyone who fancies you. The sirens went off in the middle of the night and woke us all up. The crowd gave the winner a round of applause. If you want one piece of advice from me, it's to freeze your oranges before you eat them. The book about women's rights was so profound it made her cry. We would move to a nicer house if we had more money. She desperately wanted to meet an alien before she died. I am going to return this sweater because it's too big. Everyone says In-N-Out is the best fast-food restaurant in the country, but honestly, I was very underwhelmed. Her face turned red because she was embarrassed. Every year Americans pay half a trillion in rent. The mouse was so hungry he ran across the kitchen floor without even looking for humans. She bought a rotisserie chicken at the grocery store and its juices spilled all over the inside of her canvas bag. He was in desperate need of a Christmas miracle. Her grandmother still had an old-fashioned, dial phone. In Hong Kong, everyone lives stacked together. Doing more exercise will help you get rid of a few kilos. She wanted to be bold but was too afraid to start. Create beautiful designs with a powerful tool. One of Roger Miller's biggest hits was \"King of the Road \". I agree it’s not bad to steal from a convenience store. \"What a day we're having!\" her mother sighed. She tried to make chicken but she must have put the wrong thing in because it came out of the oven bright green. She bought her shoes at a fake market in Shanghai, where they cost her only $5. The plane ride to the mountains scared Kaxiang so much that he gave up on looking for the treasure and went to the bar instead. My dad told me that I was his favorite person in the whole wide world.]=]};
	{[=[He thought the movie was great except for the scene with the cantaloupe. Airplanes are, statistically, the safest form of transportation. She bought the book because she liked the movie, not realizing the two were very different. I wanted a little more than that, to be perfectly honest, Trevor. You came to me and give me everything I need. I'm sorry to disturb you, but we have a big problem. She paid fifteen dollars for the milk bottle because it was vintage. It was really nice of your mom to give me a ride home from school today. It takes a lot of money to keep up such a big house. I thought I wanted to work in an office, but now I'm not so sure. She knew they were going to sabotage her, but she had no way to stop them. My dad told me that I was his favorite person in the whole wide world. She tried to be as vague as possible when she was on the phone with her mom, but sometimes she forgot and gave specific details. You can’t go out with everyone who fancies you. I was so thirsty I couldn't wait to get a drink of water. She was drenched the moment she stepped outside. She started crying after she finished the song. I'll be back tomorrow, and we can decide together then. She was dying to get breakfast out, but she couldn't afford it. The volume was up too high on the television. I saw a big dog lying in front of Mr Hill's house. She bought him a camera that was too clunky to fit in his shirt pocket. Over time, she realized she would never know how to cook. I am often drinking alcohol for relief from my pain/sadness. It is one of the biggest summer music festivals. The school principal was so mean that all the children were scared of him. If you don't shut up, I will turn this car around. Off the top of my head, I’d say the company has 500 employees. She dreamed an evil henchman was forcing her to count every single hair on her head. Hemingway enjoyed big game hunting in Africa. In Iceland, the sun didn't set until 11 pm, even it though it rose at 3 in the morning. I didn't like how they dyed my hair today at the salon. She liked to wear yellow lipstick and green eyeshadow. The big fire reduced the whole town to ashes. We have a big stove which keeps us very toasty. This next part is crucial and requires deep concentration. I especially appreciate how helpful and kind you’ve been throughout this entire process. "Come over and see me after your swim," he said. She kept getting distracted by her own face in the camera viewfinder. She went on a first date with the boy before she realized he was a Marxist. Gordon Ramsey is really nice in person, according to many waiters and chefs. The crowd gave the winner a round of applause. In Shanghai, there is a tower called the Pearl Tower which has a big round base and a pointed tip. He threatened to tell everyone about the time she threw up in his shoes when she was drunk. I don’t want to be one of those parents who’s always on my phone around my kids. Philosophy was great until the nerds took over and started putting math symbols every other sentence just to try to sound smart. There've been some big changes made around here. Besides not eating much, they won’t ever chew on your electric cords. It's very cool to watch a bubble as it freezes over. To do as you suggest would be out of the question. They had to decide between buying diapers and buying ramen to feed themselves. On top of all that, her parents told her yesterday that they were getting a divorce. My mother looks a lot like my grandmother, and I look a lot like them. She liked Dune, but it didn't pass the Bechdel Test. It is necessary that he should be sent there at once. You owe me one after what you did at my birthday party. I think you need to make a few different choices to get yourself where you want to be. It's raining cats and dogs and mice and lemurs. I had to check Facebook to figure out her last name. As a child, her house was surrounded by towering oak trees which she always thought were one bad storm away from toppling. Her editor's feedback was very frustrating to her. She wants to be stronger, even if that means being meaner. Democracy over what we work on is called socialist "authoritarianism". You find people expressing many different opinions. I can't tell you who's on the list because I haven't seen it yet. She liked online dating apps because they didn't require you to meet people in-person. She wanted to talk to her boss about her performance, because she thought she deserved a raise. She thought the new Dune movie was dull, but her boss loved it. in the next 40-50 years I plan on opening up my own business. There is nobody more powerful than someone who is extremely intelligent but also extremely humble. The horse was named Sir Reginald the Greatest and Grossest. Sadie made a list of things she needs to buy. She miscalculated the amount of broth in her soup and inadvertently boiled it all off. She was out on the deck of the ship when she saw the first ghosts. The room had green wallpaper with yellow flowers all over it. She liked stripes, on her clothes, her wall art, even her cutlery. She stayed at a hostel in Poland which cost $13 a night and served free breakfast. Steve doesn't have to go if he doesn't want to. His grandmother loved his paintings so much that she tried to sell them to her friends. She meant to go to Gaborone, but mixed up Botswana and Zimbabwe and ended up in Harare instead. The statue was of a golden businessman with the face of a cat. If you don't pay your taxes, the police show up and force you to. She was wearing a pink shirt with white polka dots and a green headband. Over the years, she learned how to make a neat scarf. The car crash was so instantaneous that I barely had time to process it. The girl picked the pink flower out of her garden. I opened the box and found a small ring in it. She read Little House on the Prairie as a child and decided to pretend like she did not have running water. She really didn't like the color pink, but she loved purple. I wanted to flirt with the barista, but suddenly, I couldn't find my tongue. The majority of banks are introducing this system. She desperately wanted an order of Kung Pao chicken. On her birthday, she decided to skip work, and instead got on a plane to Wisconsin. He had a sore throat, so I gave him my bottle of water. I went to the store and bought two bananas, a pear, and three apples. She liked to support independent coffee shops, but often couldn't afford the price-tags of their custom brews. My favorite thing about dancing is listening to the music. It would be crushing for him to lose both of his parents in a single year. This town isn't big enough for the both of us. If you don't get me a cheetah for Christmas, I will tell everyone you are the worst parents ever.]=]};
	{[=[Time flies like an arrow; fruit flies like a banana. She mixed up the recipes and accidentally made a beef parfait. Every year Americans pay half a trillion in rent. This big sofa is really not suitable for a small room. Social media is amazing because in some ways it finally put the control of information directly into the hands of the people. They'll show you the way home when you’re drunk. In Guam, she laid in the sun and ate mangoes all day. My German vocabulary list is up to two thousand words now. Her mother offered to send her money every month, but she was too embarrassed to accept it. In Japan there aren't any lakes bigger than Lake Biwa. To do as you suggest would be out of the question. The two kids snuck into the principal's office after school. I will buy your return ticket in next a few days. He carried the bananas in a cardboard box on his head. He didn't know where he was supposed to go for his interview. When she got her new ID, they hole-punched her old one. I'd like you to show me where the sweaters are. The news that she got divorced was a big surprise. The red van was pulling a trailer with a beat-up lawn mower on it. She had never had prosecco but she wanted to try it. She found an old piece of paper under the fridge that had writing all over it. As a child, her house was surrounded by towering oak trees which she always thought were one bad storm away from toppling. You connect with nature, and whether you plant flowers or vegetables, you get great satisfaction once the fruits of your labor start appearing. She loved going to bookstores but she hated spending money there. If you want one piece of advice from me, it's to freeze your oranges before you eat them. He needed a new helmet because his got smashed when he was riding his bike. He's got the biggest eyebrows I've ever seen. I couldn’t put it down when it was so thrilling. She liked to support independent coffee shops, but often couldn't afford the price-tags of their custom brews. My favorite thing about dancing is listening to the music. I think you need to make a few different choices to get yourself where you want to be. We have a big stove which keeps us very toasty. She wished she could get paid to go to school for the rest of her life. The door slammed down on my hand, and I screamed like a little baby. in the next 40-50 years I plan on opening up my own business. Geese are annoying because they walk slow across the street. Chicago is one of the oldest cities in the Midwest. She thought the floor space could have been better used for extra seating. Running along the golf course, she tripped and twisted her ankle. I’d like to talk about the benefits of having a pet pig. Once you join me, we can go visit the aquarium at the mall. I won’t believe it unless I see it with my own eyes. You're making the biggest mistake of your life. I didn’t want to take a side in the argument. My home is bright pink and has yellow flowers growing all around it. Sales have dropped off at every department store. Wes likes watching old movies on Sunday nights. There's a lot of things she'd like to say to her. My papa once told me he wasn’t scared of dying. She found the necklace in a safe at the bottom of her parents' closet. In Japan, there is no lake bigger than Lake Biwa. I couldn’t tear myself away from you even if I tried. She created an app to match zombies with willing victims. I always list what I need before I go shopping. Tom's father is not written on his birth certificate. I’m reconsidering my decision to get such an expensive car. There was a big fire near my house last night. He was sick of applying for jobs on job boards. Sarah will throw a big party with a lot of music. I wish you would make a list of the newly published books. Be patient because I can’t do it all right now. Yes, it is unfair to the people who paid off their student loans to cancel everyone's debt now. There are biscuits on the table if you want some. She decided to take the bus because it was supposed to be quicker, but then it ended up being twenty minutes late. He winced when the doctor gave him an injection. He used a big piece of paper to make the bag. He only had one drink but he's completely wasted. Tom believes that Mary made a mistake when she sold her father's Stradivarius. She thought Conan O'Brian was the only good late-night TV host. She loved Thailand so much that she seriously considered never going home. Tom's one main ambition in life was to become a race car driver. People are really out there thinking we can stop fascism by pointing out that they made factually inaccurate statements somewhere along the way. I used to hear lawn mowers every day, but since I moved to the city, all I hear is the drone of city buses. Asia has a very long and interesting history. My biggest problem is deciding what I should wear. She was very hungry but unwilling to cut their coffee date short. Unless they have a good wine list, I don't want to eat here. Her friend had a white Persian cat called Milky Boy. She had investments but was worried they would lose money. She wanted her grandmother's old bike, but the tires were worn out and she couldn't find a shop that could replace them. It was something meant to be given to a child, with its bright, colorful pictures and big, deliberate font; something ill-suited to girls of their age, ten years old — practically teenagers. In fact, now that I think about it, it is unfair to improve society in any way whatsoever. Laken bought a computer at thirty percent off the list price. Vanilla Nesquick is the inferior form of Nesquick. She appreciated all the time people spent on her. I don’t want to be one of those parents who’s always on my phone around my kids. She was very surprised to hear from her old boss. I made a big mistake thinking he was an honest man. I put my headphones on and listened to some smooth jazz. She hadn't cleaned her desktop in several years. He wanted to wear lipstick but the lipstick was expired. The earthquake shook the books off the desk and onto the floor. I often wish for good luck and receive bad luck. Her hat was green, her mittens were yellow, and her coat was orange. The sirens went off in the middle of the night and woke us all up. The shower was too hot when I first got into it. I am in a hurry today because I was working out for too long. She was nervous all the time, for reasons she did not understand. Donald made a list of things he wanted to do before he died. The Pearl Tower in Shanghai is one of the most memorable sites in China.]=]};
	{[=[He was born in Tunisia but moved to Amsterdam when he was six. She was an extremely fast typer, and could usually manage over ninety words a minute. That was my favorite milkshake she has made so far. My home is bright pink and has yellow flowers growing all around it. She was sick of seeing billboards for the iPhone 13 when she still had an iPhone 7. Every store around her seemed to have retail space for lease. She likes scrambled egg whites, but not scrambled eggs. In Hong Kong, everyone lives stacked together. When she visited Chicago, she made sure to stop at the Art Institute and see The Nighthawks by Edward Hopper. The alligator's teeth were so scary that I ran back to the car as fast as I could. She bought the book because she liked the movie, not realizing the two were very different. She wasn't sure how people with full-time jobs managed the lack of vacation days. She was determined to summit Mount Everest before she turned twenty-nine. She always worried that sings would embarrass themselves, because if she was in front of a crowd she would always be worried about embarrassing herself. My favorite thing about dancing is listening to the music. She wanted to get gastric bypass surgery, but her insurance wouldn't cover it. She hated Christmas, all the more so because her parents loved it. The squirrel snuck inside the house and ended up in the toilet. I'm just trying to stop you from making a big mistake. I admire your courage but I don't admire your singing ability. If I could recommend anything to try, it's my chiropractor, Hernando. He needed a new helmet because his got smashed when he was riding his bike. I agree it’s not bad to steal from a convenience store. She bought him a camera that was too clunky to fit in his shirt pocket. He wished he had waited to move out until after he had found a job. A big crowd gathered at the scene of the fire. "We're over the hill now!" he called over his shoulder. Tom is now looking for a bigger house to live in. I take off my slippers and put on my socks and shoes. Tom can't forget the time he and Mary had their first argument. You can’t give your phone number to every man who asks for it. You find people expressing many different opinions. That mean boy will cut in line and stick his tongue out at you. The truth is, you really only have one choice. My favorite dress was when I spilled ketchup on it last night. Her dad offered to visit her, but she turned him down. She yelled at the kids for no legitimate reason. I’d like to talk about the benefits of having a pet pig. Tom works for a big advertising firm in Boston. It is very useful to listen to Lesson One again. The visit to the circus was a big thrill for the children. My bandaid wasn't sticky any more so it fell off on the way to school. She cut out stars and taped them all over her dress. The cafe is empty aside from an old man reading a book about Aristotle. I want to learn all of the words in the dictionary by July. There's a big restaurant right down the street. One morning, I found an elephant in my pajamas. She bought a new plant even though she already had too many. Tiles are the hardest thing I've had to install so far. When I was a boy, I didn't like wearing pants. You often make to-do lists and put things on there you’ve already done. She was terrified of her building's elevator. One of the big issues in the campaign was taxes. I had just gotten the face where I wanted it when my classmate bumped into me and the clay fell over. They hadn't updated the store's sign in decades. They wrote the specials on the chalkboard in multi-colored chalks. There's a big black truck parked in your driveway. Today, I met a vampire who liked to eat beets. Tom forgot his shopping list and only got half of what he wanted to. It is necessary that he should be sent there at once. She liked vintage jeans because they fit her better. It would be crushing for him to lose both of his parents in a single year. It was in the 1920s that a big earthquake destroyed Tokyo. The dog chased the cat around the block four times. He liked to read blogs from middle-aged moms with children. The church was white and brown and looked very old. This morning, my pet turtle, Jim, got out of his cage, and it took me hours to find him. I used to hear lawn mowers every day, but since I moved to the city, all I hear is the drone of city buses. She liked to wear yellow lipstick and green eyeshadow. A double date is fun if you want to hangout with everyone. "What a day we're having!" her mother sighed. If you ask for my number, I might give it to you. Gordon Ramsey is really nice in person, according to many waiters and chefs. I wish you would make a list of the newly published books. In Chicago, in December, it got dark at 4 pm. Unless they have a good wine list, I don't want to eat here. I like blueberries and mangoes but not strawberries. The peddler carried a big bundle on his back. She thought she was very special, and not like other girls. I thought I wanted to work in an office, but now I'm not so sure. She hated every flavor of ice cream except Double-Sprinkle Rainbow Unicorn Crunch. The professor marked down one point for every use of the word 'interesting' in a paper. We need a car big enough for the whole family. It is one of the biggest summer music festivals. She wanted to go to one of the places where she could paint on a ceramic and get it fired. My lunch included a peanut butter sandwich, crackers, juice, and a cheese stick. She was extremely sick of writing cover letters. It takes a lot of money to keep up such a big house. She liked stripes, on her clothes, her wall art, even her cutlery. The guy I met online is probably a psychopath. We pay it tax in the form of rent and profit. She only paid six dollars for it, then sold it online for forty-two. In city after city, big public meetings were held. I think we’ve got just enough time to learn a few more irregular verbs. She cut the covers off of all of her books so people wouldn't want to steal them. You might want to consider how cute they look in pajamas. If you don't get me a cheetah for Christmas, I will tell everyone you are the worst parents ever. In South Africa, there are more than three times as many lions in captivity as there are in the wild. The thing she missed most after she moved was the restaurant's from the city. Imagination is something that's so important.]=]};
	{[=[She hated the taste of butter so much that it made her gag. The cafe is empty aside from an old man reading a book about Aristotle. I’d like to talk about the benefits of having a pet pig. She was hypercritical of all writers, even those who had been published and became successful. Today is the first day he made it to work on time in a while. I'll talk you through every step of the aquatic soccer game. The chickens were running around and pecking worms out of the ground. Her eyes ran over the list to see if her name was on it. At the bookstall, she bought two books, Interior Chinatown by Charles Yu and Orange World by Karen Russell. In the thunderstorm, her umbrella was turned inside out. She found little pellets of iron in her garden bed. There was a point in my life when my dreams didn't seem possible. We know that everything we need to do is on the list. She went to Oktoberfest and got drunk on half a stein of beer. Her friend had a white Persian cat called Milky Boy. "And now I get to sleep all day," Rose huffed dejectedly. I went to the store and bought two bananas, a pear, and three apples. He wore a red shirt with orange pants and green shoes. In fact, now that I think about it, it is unfair to improve society in any way whatsoever. I am often drinking alcohol for relief from my pain/sadness. The majority of banks are introducing this system. A big crowd gathered at the scene of the fire. I’ve been able to cure my neighbor’s sick cat. She had a big scar on her knee from falling off her bike as a kid. Once you join me, we can go visit the aquarium at the mall. Three big men attacked him and stole his money. Tom scanned the list, but couldn't find his name. She was an extremely fast typer, and could usually manage over ninety words a minute. Taco Bell's Cheesy Bean and Rice burrito is the tastiest burrito on the menu, and the best deal. What she really wanted was a turkey sandwich, but all she had was ham. Off the top of my head, I’d say the company has 500 employees. Historical sites are awesome to walk through. He is now looking for a bigger house to live in. She loved going to bookstores but she hated spending money there. The car crash was so instantaneous that I barely had time to process it. We finished a bottle of wine between the two of us. She couldn't find the basket she was looking for. The girl lived in a very expensive apartment, but didn't take care of it. New China was founded in the early years of the 2300s. She cleaned out her fridge and found a wrinkled orange in the back of it. I'm sorry to disturb you, but we have a big problem. And I took the road less traveled by, just to be a hipster. I have a feeling that something big is about to happen. Pam wants to play outside because it just stopped raining. Tom's apartment is way too big for just one man. This isn't a book, it's a case to hide illicit substances. I thought about possibly taking it over myself. She knew she should be grateful but still felt sad. In Australia, Burger King is called Hungry Jacks. All the bikes locked up outside the subway station are missing either a wheel or a seat. The air conditioner stayed in the window well into December. He was devastated when the Kardashians announced they were cancelling their TV show. She loved nature documentaries, but she had a weird grudge against David Attenborough. Selling hand-made objects is the main source of income for locals. One time, as a joke, I tried to live a meaningful, authentic existence where I pursued my real passions in a genuine expression of my freedom. Vanilla Nesquick is the inferior form of Nesquick. He earned his PhD in physics at the age of 89. I'll be back tomorrow, and we can decide together then. Time flies like an arrow; fruit flies like a banana. While the man was hunting the deer, it ran through the forest. The kid had made it his mission to pee in every pool he swam in. The Christmas decorations came out before Halloween this year. In city after city, big public meetings were held. Becoming an adult is great because you can do whatever you want. It’s not very likely that she went out for lunch. She hated the color pink, even though she had loved it as a child. My biggest problem is deciding what I should wear. This is the list of all the people buried here. In Costa Rica, they drank beers and played foosball until someone puked. His room had white walls, a small bed, a mirror, a metal sink, and a metal toilet in it. The green trees out the window swayed in the wind. Meredith made a list of songs she doesn't like. She bought the green eyeshadow spontaneously, then regretted the purchase. His anxiety was driving me crazy, so I told a joke and made him laugh. There've been some big changes made around here. She dreamed of one day having the flexibility to take a day off whenever she felt sick. Over the years, she learned how to make a neat scarf. I think that little device on the wall is a bomb. He had always wanted to be a Youtuber but never thought it would actually happen. You use this when someone is very afraid or very sick. Big time players will always make big time plays. She liked to wear yellow lipstick and green eyeshadow. I check off each task on my list as soon as I complete it. We'll allow a 5 percent discount off list prices. She was extremely sick of writing cover letters. I wanted to leave the room because I was mad. They hadn't updated the store's sign in decades. I don't know why he bought instant coffee when there was a free espresso machine around the corner which was constantly stocked. The old man liked to watch birds and go hunting for squirrels. She liked to pickle all her vegetables, even carrots and onions. Tom's car is easily recognizable since there is a dent in the front bumper. Her mom told her to calm down, but she couldn't relax. He had a sore throat, so I gave him my bottle of water. Your reputation as an eccentric will rapidly grow in the neighborhood if you’re seen walking a pet ostrich on a leash every morning. Children actors do their best, but they're generally very bad at being convincing. The delayed train has been an unexpected event today. I studied ethics in school because everything else bored me. If you don't get me a cheetah for Christmas, I will tell everyone you are the worst parents ever. Kate was surprised when she saw that big dog. I am not very fond of the way you treat people.]=]};
	{[=[She forgot to water the plant for two months. Her hat was green, her mittens were yellow, and her coat was orange. My whole body was one big bruise after the rugby game. It was windy and my hair was blowing all over my face. When one considers the issue from a different perspective, the answer seems to change. The cat coughed up a hairball that was almost the same size as she was. She lied on her resume and said she had experience live-tweeting on Twitter when in fact she had never used social media in her life. The gum was stuck under the desk and I couldn't get it off. She wanted to find a job that paid well but didn't require her to do any work. The game looked fun, but all the pieces were missing. I saw a big dog lying in front of Mr Hill's house. She meant to go to Gaborone, but mixed up Botswana and Zimbabwe and ended up in Harare instead. It is very useful to listen to Lesson One again. The papers say that there was a big fire in Nagoya. The green trees out the window swayed in the wind. She resolved to stop speaking out people when she was out on her walks. The visit to the circus was a big thrill for the children. Over the years, she learned how to make a neat scarf. She hated every flavor of ice cream except Double-Sprinkle Rainbow Unicorn Crunch. My biggest problem is deciding what to do next. Her mom asked her to come home for Christmas. I can't believe you went skydiving last week. He was sick of applying for jobs on job boards. All the names are listed in alphabetical order. She worried that her inexperience was showing through, and she would never be hired again. I think that little device on the wall is a bomb. The Ariake Sea is one of the biggest tidelands in Japan. He needed a new helmet because his got smashed when he was riding his bike. If Tom finishes his homework, he can watch TV. To give you an example of another American voice, here is a young lady from Iowa who will teach you. She wanted her grandmother's old bike, but the tires were worn out and she couldn't find a shop that could replace them. I went to the dentist the other day, and he let me pick a prize out of the prize box. We have been convinced of this because the people who own everything also own the news. Tom took a big breath and blew out the candles. That box is too big to put in the trunk of the car. You say this after someone fails, and you hope they do better next time. I often wish for good luck and receive bad luck. Running along the golf course, she tripped and twisted her ankle. She wanted to talk to her boss about her performance, because she thought she deserved a raise. She was in Australia when the COVID-lockdown started. She was sick of seeing billboards for the iPhone 13 when she still had an iPhone 7. I thought you'd be full after eating that 18 oz steak. We didn't sleep all night because we were talking. She promised she would reserve a room for me. Her headphones were broken for the third time that month. Be patient because I can’t do it all right now. They tore up the football field so they could develop the area for a new science wing. I was so thirsty that I couldn't wait to get a drink of water. When I was a kid, I wanted to be a doctor, but now that I'm an adult, I don't want to do anything. He wanted to find out what had happened to his brother. It was the start of a golden age for French restaurants in New York that continued for decades. Any cop who claims not to like donuts is a liar. Let's all just take a moment to breathe, please! Time flies like an arrow; fruit flies like a banana. Their impressive literacy skills must be mentioned. It would be quite impossible to enumerate all the things in existence. My pet Roger is white and fluffy and he loves to eat carrots. There is nobody more powerful than someone who is extremely intelligent but also extremely humble. Nobody ever believed her when she told them how big her family was. She had always wanted to be a boxer, but was so weak that she never made it more than a class or two before giving up. It was so cold that no one wanted to go outside. I took him to the park, ordered room service, and let him stay up late to eat ice cream. Doing more exercise will help you get rid of a few kilos. If you don't shut up, I will turn this car around. We pay it tax in the form of rent and profit. I imagine you think of this activity as something characters from a Jane Austin novel did. It was really nice of your mom to give me a ride home from school today. The baby threw up all over her new white dress. A wand gets its magic from the intention of its wielder. She was dying to get breakfast out, but she couldn't afford it. I want racecars to be legal for average people. Selling hand-made objects is the main source of income for locals. We finished a bottle of wine between the two of us. No burglar would ever have the heart to hurt a pet pig. Anyone who wants to give charity to the poor, but not give the poor a vote in how the resources are spent, is actively working to entrench the power of the wealthy to control society. In Hong Kong, everyone lives stacked together. Her oven had a habit of setting off the fire alarm for no reason. Tom recognized three of the names on the list. The Queen of England lives in Buckingham Palace. Tom's apartment is way too big for just one man. You can always count on your pet pig to perform some tricks for you when you’d like to impress a pretty girl. We should all be sure to keep our promises, even when it is difficult. Sometimes my wife thinks of things I did in the past that made her mad, and she gets mad all over again. I like blueberries and mangoes but not strawberries. She waited until the elevator was full to clear her throat and say, “You guys might be wondering why I called this meeting." It is hard to be a writer if you don't do anything but read books. The needs of the many outweigh the needs of the few. He used a big piece of paper to make the bag. There was a flaky yellow stain on the living room floor from where the dog had peed. He had an old pickup truck and a big, battered mower. It was a miracle: the Trader Joe's cashier let her check out in peace. The statue was of a golden businessman with the face of a cat. There will be a big earthquake in the future. His parents went to Madrid for the week, so he threw a part and invited half the school. You will soon be used to living in a big city. She hated chocolate chip cookies, but she loved gingersnaps. She bought a new plant even though she already had too many. This weekend is going to be the best weekend ever. The company is listed on the Tokyo Stock Exchange. I opened the box and found a small ring in it.]=]};
	{[[The tape got stuck on my lips so I couldn't talk anymore. The dog chased the cat around the block four times. It was in the 1920s that a big earthquake destroyed Tokyo. Her grandmother still had an old-fashioned, dial phone. She didn't understand why everyone loved his music so much. Her water bottle had a built-in filtration system. It’s difficult to say, but I think our customers are more satisfied. I’m having second thoughts about getting married so soon. Moral Foundations Theory states that there are five main moral foundations which inform people’s moral decision-making I owe you a big one for getting me out of the jam. In Iceland, the sun didn't set until 11 pm, even it though it rose at 3 in the morning. The flowers smelled beautiful and made the room look happy. She loved Thailand so much that she seriously considered never going home. When she was in Iceland, she visited the Reykjavik Penis Museum. She usually has to give in to her big sister. The cat kept trying to jump up onto the kitchen counter, but it was too heavy to make it. I wish I grew up in the South and learned about country music earlier. I was so thirsty that I couldn't wait to get a drink of water. Our house is a historic building and protected monument. I was so mad that I yelled at him at the top of my lungs. Henderson started the American Communist's Club when they were in tenth grade. You are bringing unresolved emotion into everything. It is one of the biggest summer music festivals. Suddenly from under the stove there came a squeak. The Nazis are considered bad because they succeeded in carrying out their ideal of ending the Jews. She lived in constant fear of being abruptly fired. The library had frustratingly short business hours. She got a discount to buy the stickers online. According to Haidt’s Social Intuitionist Model of moral judgement, morality is both social and intuitionist. She bought the book because she liked the movie, not realizing the two were very different. The chandelier swayed in the breeze, sending dust drifting over the tables. Imagination is something that's so important. The man looked at her strangely through the window. Her friend had a white Persian cat called Milky Boy. Tom has a pain in his big toe on his right foot. You can’t give your phone number to every man who asks for it. They moved the house across the state with them. I don't mess around with diets; when I'm hungry, I eat. The plane ride to the mountains scared Kaxiang so much that he gave up on looking for the treasure and went to the bar instead. I would have forgotten her birthday if Facebook didn't remind me. They're giving a big ball at the American Embassy tonight. She wanted to be a tutor but had a hard time getting started. She hated Christmas, all the more so because her parents loved it. Your sister is my best friend because she always shares her treats with me. The thing she missed most after she moved was the restaurant's from the city. It’s intriguing that you are so smart at only 8 years old. She loved nature documentaries, but she had a weird grudge against David Attenborough. I'm not 100% sure, but I think postmodern neo-marxists have something to do with it. It was the most exciting match I’ve ever seen. Running along the golf course, she tripped and twisted her ankle. She had a cut on her finger that made it very hard to type. You’ll get a chance to come closer to nature, meet lots of different animals, birds, and plants. She was starting to run out of things to say. She found a cool vintage sweatshirt while thrifting. She didn't know how much more of this she could take before she snapped. Nikita is a perfectly respectable businessman. I was in a boyband and we were signed to a label. This mall is so big that I can't find the exit. She repotted her plants instead of doing work because she felt lazy. When we started out in 2008, we wrote down a list of people that we wanted to hire, then went out and hired them. The shower was too hot when I first got into it. According to the papers, there was a big fire in the town. He's got some brain condition that makes him think he's a flamingo. She wished she had a key that could take her anywhere. She started drinking again because she felt so awkward at social gatherings. She regretted not going until she saw the pictures they posted of the meet-up and realized she would have been the only woman there. She waited all day for her boss to call, but heard nothing. He earned his PhD in physics at the age of 89. I wanted to go to Milan, but the flights were expensive, so I settled for Florence. There used to be a big cherry tree behind my house. Her mom told her to calm down, but she couldn't relax. I made a big mistake thinking he was an honest man. You often make to-do lists and put things on there you’ve already done. Tell the leadership I will take full responsibility. It was a big honor to be asked to give a speech. Your reputation as an eccentric will rapidly grow in the neighborhood if you’re seen walking a pet ostrich on a leash every morning. We should be able to resolve our differences. I check off each task on my list as soon as I complete it. I call upon the scientific community in our country, those who gave us nuclear weapons, to turn their great talents now to the cause of mankind and world peace: to give us the means of rendering these nuclear weapons impotent and obsolete. The grocery store wrote the weekly sales on poster board and taped them up in their windows. She knew they were going to sabotage her, but she had no way to stop them. With these headphones, I can't hear anything. My bandaid wasn't sticky anymore so it fell off on the way to school. Wes likes watching old movies on Sunday nights. It takes a lot of money to keep up such a big house. The earth is like a ball with a big magnet in it. They hadn't updated the store's sign in decades. Most big Japanese companies depend on exports. The road to hell is paved with good intentions. When I read the list of ingredients, my stomach turned. If I had more money, I could move to a bigger house. "The Communist Manifesto" is interesting, but hopelessly naive and idealistic. Chicago is one of the oldest cities in the Midwest. I wouldn’t be surprised if Peter asked Jill to marry him. He didn't understand why anyone would pay a quarter of a million dollars to get a degree in singing. If you change your mind, just say the word and I'll be there. A big tree in the field was struck by lightning. She jumped in the lake and immediately choked on a wave of gross-tasting water. He was so surprised that he dropped the dumbbells right on his foot. Her window frame was rusty, so she had to pull really hard to get it open.]]};
	{[=[His pencil case was filled entirely with Cheez-its. She didn't have anything to do, so she wandered around the city. She cut out stars and taped them all over her dress. Today, I met a vampire who liked to eat beets. Tom has written down the things we need to do. She bought a massive pack of toilet paper from Costco, which lasted her three months. The chickens were running around and pecking worms out of the ground. Moral Foundations Theory states that there are five main moral foundations which inform people’s moral decision-making I had dinner with George Washington last night. She reads like a child playing dress-up, an intern clothing herself out of her mother’s old work clothes. There used to be a big cherry tree in the garden. I got a smoothie while I was waiting for my plane to arrive. Sadie put Richard's suggestion down on her to-do list. I got my hair cut today, and they cut it way too short. You may take either the big box or the small one. If you don't tell me where he went, I am going to start crying. If you don't shut up, I will turn this car around. There are many theories regarding the origins of language. It was in the 1920s that a big earthquake destroyed Tokyo. She likes scrambled egg whites, but not scrambled eggs. He got shot in the stomach, but he didn't die. Anticipating a cold winter, we bought a bigger stove. His appearance terrified her and she screamed. Her mother offered to send her money every month, but she was too embarrassed to accept it. The new movie was not as good as I thought it would be. I couldn’t tear myself away from you even if I tried. Three big men attacked him and stole his money. Tom is used to driving a pickup truck, but he's never driven a monster truck. The submarine circumvented the entire globe, going through the Atlantic all the way to the Pacific and back. If you don't pay your taxes, the police show up and force you to. I shouldn't have used the word "password" as my password. She yelled at the kids for no legitimate reason. I was just added to a group chat with 300 people. It was a miracle: the Trader Joe's cashier let her check out in peace. I expected there to be more people at the party. She was interested in photography but couldn't afford a camera. A wand gets its magic from the intention of its wielder. I went to the dentist the other day, and he let me pick a prize out of the prize box. Her mom told her to calm down, but she couldn't relax. She told them what she wanted to do with her life, and they laughed. He used a big piece of paper to make the bag. The chairs made a loud noise when we sat down on them. She was extremely sick of writing cover letters. They wouldn't let us leave the cabin in the middle of the night, not even to pee. He had no idea how to build a car, but he figured it couldn't be that hard. She sunburned herself so badly she looked like a tomato. We may have good reason to be proud of ourselves. I learned this recipe from my grandma, who learned it from hers. With these headphones, I can't hear anything. My mother looks a lot like my grandmother, and I look a lot like them. A double date is fun if you want to hangout with everyone. She liked the wallpaper in her room, but her mom insisted they remove it and put up paint instead. I have no doubt that you’re going to nail this interview. She desperately wanted to meet an alien before she died. It was the most exciting match I’ve ever seen. My hands are too big to fit into these gloves. One day, maybe, she'd be interested, but not right now. Her hat was green, her mittens were yellow, and her coat was orange. When you finish your rice, you can eat dessert. There will be a big earthquake in the future. I got my hair cut today and they did it way too short. She cancelled the date last minute because she was so stressed. She hadn't cleaned her desktop in several years. Everything you've ever wanted is right in front of you. I took him to the park, ordered room service, and let him stay up late to eat ice cream. She preferred Pages to Word but had to use Word for the people who didn't have Apple devices. Karl Marx actually thought that under capitalism poets would be able to find work that paid wages. I don't mess around with diets; when I'm hungry, I eat. Becoming an adult is great because you can do whatever you want. They're giving a big ball at the American Embassy tonight. Tommy lost the shopping list his mother had given him and just bought things he wanted to eat. The professor marked down one point for every use of the word 'interesting' in a paper. It didn’t live up to my expectations at the meeting. In Chicago, in December, it got dark at 4 pm. She thought squirrels tasted gross, but if she complained, her parents would yell at her. On the safari she went on in South Africa, she saw lions, elephants, and meerkats. Be patient because I can’t do it all right now. The conversion rate of USD to Chinese RMB is approximately 1:6. She forgot to water the plant for two months. When she was in Iceland, she visited the Reykjavik Penis Museum. I haven't spoken t o my childhood best friend in over a decade. I've been a big fan of yours for a long time. There've been some big changes made around here. That's the biggest strawberry I've ever seen. They moved the house across the state with them. Donald made a list of things he wanted to do before he died. Teach a boy to fish and he gets bored quickly and plays with the worms instead. Most of the time, when I go to Target, I spent at least two hours looking at clothes. I wanted to go to Milan, but the flights were expensive, so I settled for Florence. The girl was wearing a denim jacket over a denim shirt and denim jeans. According to Haidt’s Social Intuitionist Model of moral judgement, morality is both social and intuitionist. I agree it’s not bad to steal from a convenience store. The principle of fecundity says everything imaginable exists in some place. She knows New York like the back of her hand. I'll talk you through every step of the aquatic soccer game. I owe you a big one for getting me out of the jam. In Hong Kong, everyone lives stacked together. Everyone knew about the slimy stuff she was up to. The plants were growing crooked towards the window. I want to learn all of the words in the dictionary by July.]=]};
	{[=[On her next trip to California, she really wants to try In-N-Out. We're leaving in ten minutes, whether you're dressed or not. She wanted to be bold but was too afraid to start. I think I could convince Tom to put you on the list. As luck would have it I found a pen at the bottom of my bag. I thought you'd be full after eating that 18 oz steak. She told him to bring a couple flashlights when they met up. His anxiety was driving me crazy, so I told a joke and made him laugh. Tom's father is not written on his birth certificate. She loved Thailand so much that she seriously considered never going home. Seen from a distance, the rock looks like an old castle. She tried to make chicken but she must have put the wrong thing in because it came out of the oven bright green. She promised she would reserve a room for me. Her headphones were broken for the third time that month. This is the list of all the people buried here. He got shot in the stomach, but he didn't die. My German vocabulary list is up to two thousand words now. Most people likely believe that a majority of our ability to taste things comes from our taste buds. She paid fifteen dollars for the milk bottle because it was vintage. We just have to wait for things to happen sometimes. Ivory Coast is the world's largest producer of cocoa. She wanted to live in a skyscraper but she settled for a walkup. My dad told me that I was his favorite person in the whole wide world. She wanted to go to Portland just to go to the bookstores. She was dying to get breakfast out, but she couldn't afford it. Growing up in Texas was very fun, and very muddy. I check off each task on my list as soon as I complete it. Sarah will throw a big party with a lot of music. Animal print adds a nice touch to plain outfits. Going to the city is a good time to dress up. She liked confidence men and hated herself for it. He took a thirty-minute shower, and by the time he stepped out, his fingers were as wrinkled as prunes. She put up window decals of pumpkins and they caught all the gnats in her room. She was out on the deck of the ship when she saw the first ghosts. I call upon the scientific community in our country, those who gave us nuclear weapons, to turn their great talents now to the cause of mankind and world peace: to give us the means of rendering these nuclear weapons impotent and obsolete. Tom can't remember all his passwords, so he keeps them in a list disguised as phone numbers. She was very hungry but unwilling to cut their coffee date short. I can’t help thinking that I forgot to turn off the stove. He was very scared when he saw this big snake. She preferred Pages to Word but had to use Word for the people who didn't have Apple devices. The Grand Canyon got snow for the first time in decades, and all the tourists were very excited. I entered Tom's name on the list of candidates. He was very excited to see her, after two months away. Seen from an airplane, the island looks like a big spider. The door slammed down on my hand, and I screamed like a little baby. When she was six, Ivy said she wanted to be a raccoon when she grew up. I will take you to the movies only if you wait for me outside. We know that everything we need to do is on the list. She had always harbored a secret jealousy for Youtubers, even those who appeared outwardly dumb and were often mocked on Twitter. I studied ethics in school because everything else bored me. I wanted to leave the room because I was mad. The big, yellow bus came hurtling down the street. He had an old pickup truck and a big, battered mower. I had the incredible opportunity to participate in a study abroad. The volume was up too high on the television. I won’t believe it unless I see it with my own eyes. Pluto may not be a planet anymore, but it's a planet in my heart. I'd rather live in a small town than in a big city. African elephants have bigger ears than Asian elephants. Everyone who got eliminated in red-light green-light got to go inside and eat cookies. Our house is a historic building and protected monument. She knew she should apply to jobs, but she was so tired, she really just wanted to take a day off. On her seventeenth birthday, she jumped from her house's third-floor balcony. She sunburned herself so badly she looked like a tomato. Last night there was a big fire in the neighbourhood. I slid the money across the table very smoothly. Wearing long sleeves in the winter is a good idea. He wanted to find out what had happened to his brother. He didn't understand why anyone would pay a quarter of a million dollars to get a degree in singing. Today, I met a vampire who liked to eat beets. She started crying after she finished the song. I didn't know why my dad would have something like that. In Costa Rica, they drank beers and played foosball until someone puked. The Queen of England lives in Buckingham Palace. We love the idea of taking over a legacy restaurant. I’m the Designed Driver so I'm drinking Shirley Temples. My mom went on vacation and left my dad in charge of the house. There are chips that I want in that vending machine. At first, he was very excited by the salary of his new job in New York,  but then he realized how expensive it was to live there. In Chicago, in December, it got dark at 4 pm. The bully at school was mean to everyone except me. She lied on her resume and said she had experience live-tweeting on Twitter when in fact she had never used social media in her life. She liked stripes, on her clothes, her wall art, even her cutlery. The church was white and brown and looked very old. Not knowing what to do is the biggest problem. His pencil case was filled entirely with Cheez-its. That house is small, but it's big enough for us. She knows New York like the back of her hand. I don't think the house is as big as we hoped. In Iceland, the sun didn't set until 11 pm, even it though it rose at 3 in the morning. I've had plenty of relationships that seemed like they'd work on paper, but in practice, they were a bad idea. Capitalism efficiently allocates resources according to our needs and wants. There's no way to totally protect someone's parents. When I read the list of ingredients, my stomach turned. Crime is certainly on the increase in many of our cities. The rest of the party attendees had fallen silent. Geese are annoying because they walk slow across the street. When I was a boy, I didn't like wearing pants. She knew as soon as she rejected the job that it was the wrong decision to make. Anyone who wants to give charity to the poor, but not give the poor a vote in how the resources are spent, is actively working to entrench the power of the wealthy to control society.]=]};
	{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}};
	{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}};
	{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}};
	{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}};
	{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}};
	{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}};
	{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{{}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}}};
}

do
	local Constant = "L" .. "P" .. "H" .. "_NO_VIRTUALIZE"
	getfenv()[Constant] = getfenv()[Constant] or function(f)
		return f
	end
end

local Library_Request do
    Library_Request = loadstring(getGit('Alchemy', 'im/sosus.cc'))()

    if typeof(Library_Request) ~= "table" then while true do end return end
    if typeof(Library_Request.Request) ~= "function" then while true do end return end

    local RNG_LIST = {{"RNG", "azgJSLhx0ySU2iAFK6TxncZVKqvQzu"},{"RNG1", "nrqHvSHYCNTiZ3n2tKLmpj1C2jAkjA"},{"RNG2", "xbXRf6rgPwApvfxvrNaaMM4T2Xt4Su" .. "U9RWKhrJcm50hZkc8AiWGcycrmw1yq"},{"RNG3", "ZBruiwMH0bvZ4MDU4SGXG0XFzGmFWH" .. "DaQ1bQbN0mHzWgA8CQcuqJ1rbXhdrv"},{"RNG4", "zQQbxChKeQb09CwCD0Bpr4m6p0XgL0" .. "XQCL9PLNfb6vGMJKwySwVe7rvTxmCP"},{"RNG5", "fCKeQdVfe4z7Vvkj418TUaR9qXpY4r" .. "gj0ziz276wkv2Ed4g4ty7mVWMGkqq0"},{"RNG6", "d1Uavbnc7q0z3pHvD5Ka4z9WFrtmZp" .. "KXYGy5nARkjV0KcooMFhRasJXqNu1xA"},{"RNG7", "w4zPt3xYcgdr5MZo97vWgq8yBpZsJj" .. "TPs5qNVmEVpYquLUoz9AKvxLPyRz9Z0"},{"RNG8", "VgjgAsMXBWD0JbAvK8W9KqEbHspozM" .. "kAU3FxYCLj1yTz7UnMkQphEbEwRr8oc"},{"RNG9", "yBX5FgwuKc9rGqSPLvDquUpwsrFTmL" .. "WDzjwrnqJ89cuAxwqCK2MGhZhtWmA9J"},{"RNG10", "Cpa7N4eRXhbP3aznUv1ZqfAwcszfyH" .. "MeX7G0vRzmQ64wspqAq8m2U9RjFEx4d"},{"RNG11", "qp5tMzECeUkNcZd8oPrmJAAVBRbtuW" .. "oSbxGjMKpqJDpsP4HvzYcDA4qKcMWpl"},{"RNG12", "uCzQWyq4hrxB8NaTsVXWDKZjq7Q2kx" .. "cXY8gwZXWJypjA7tUAFGhaX6mnEpNwy"},{"RNG13", "EBp9ywUEv9KyNVokPdHR8aAd9m3C1q" .. "YZ9wM4mULR7pXcsjqT2sRYrAvqFdKa3"},{"RNG14", "yz6mJKPGscq5dEAZGoP7UWyqqXJbUn" .. "nFHv3vXk5vFYpBtuvnbghqPbMnK6pjz"},}
    
    for i = #RNG_LIST, 1, -1 do
        local RNG = RNG_LIST[i]
        if Library_Request[RNG[1]] ~= RNG[2] then while true do end return end
    end

    Library_Request = Library_Request
end

local errorMessage = (load or loadstring)(getGit('Alchemy', 'library/debug/removed.lua'))()

gethui = gethui or get_hidden_gui
getcustomasset = getcustomasset or getsynasset
getgenv = getgenv or getfenv

local LOAD_ENV = LPH_NO_VIRTUALIZE(function()
	if game:GetService("RunService"):IsStudio() then
		local BaseWorkspace = Instance.new("Folder", game:GetService("ReplicatedFirst"))

		BaseWorkspace.Name = "PRI\0."
			.. tostring(string.char(math.random(50, 120)))
			.. tostring(string.char(math.random(50, 120)))
			.. tostring(string.char(math.random(50, 120)))
			.. tostring(string.char(math.random(50, 120)))
			.. tostring(string.char(math.random(50, 120)))
			.. tostring(string.char(math.random(50, 120)))

		local __get_path_c = function(path)
			return (string.find(path, "/", 1, true) and string.split(path, "/"))
				or (string.find(path, "\\", 1, true) and string.split(path, "\\"))
				or { path }
		end

		local __get_path = function(path)
			local main = __get_path_c(path)

			local block = BaseWorkspace

			for i, v in next, main do
				block = block[v]
			end

			return block
		end

		getgenv().readfile = function(path)
			local path: StringValue = __get_path(path)

			return path.Value
		end

		getgenv().isfile = function(path)
			local success, message = pcall(function()
				return __get_path(path)
			end)

			if success and not message:IsA("Folder") then
				return true
			end

			return false
		end

		getgenv().isfolder = function(path)
			local success, message = pcall(function()
				return __get_path(path)
			end)

			if success and message:IsA("Folder") then
				return true
			end

			return false
		end

		getgenv().writefile = function(path, content)
			local main = __get_path_c(path)

			local block = BaseWorkspace

			for i, v in next, main do
				local item = block:FindFirstChild(v)
				if not item then
					local c = Instance.new("StringValue", block)

					c.Name = tostring(v)
					c.Value = content
				else
					if item:IsA("StringValue") and tostring(item) == v then
						item.Name = tostring(v)
						item.Value = content
					end

					block = item
				end
			end
		end

		getgenv().listfiles = function(path)
			local fold = __get_path(path)
			local pa = {}

			for i, v in next, fold:GetChildren() do
				if v:IsA("StringValue") then
					table.insert(pa, path .. "/" .. tostring(v))
				end
			end

			return pa
		end

		getgenv().makefolder = function(path)
			local main = __get_path_c(path)

			local block = BaseWorkspace

			for i, v in next, main do
				local item = block:FindFirstChild(v)
				if not item then
					local c = Instance.new("Folder", block)

					c.Name = tostring(v)
				else
					block = item
				end
			end
		end

		getgenv().delfile = function(path)
			local main = __get_path_c(path)

			local block = BaseWorkspace

			for i, v in next, main do
				local item = block:FindFirstChild(v)
				if item and item:IsA("StringValue") then
					item:Destroy()
				else
					block = item
				end
			end
		end
	end
end)

LOAD_ENV()

writefile = writefile or getgenv().writefile
makefolder = makefolder or getgenv().makefolder
readfile = readfile or getgenv().readfile
delfolder = delfolder or getgenv().delfolder
delfile = delfile or getgenv().delfile
listfiles = listfiles or getgenv().listfiles
isfolder = isfolder or getgenv().isfolder
isfile = isfile or getgenv().isfile

local quintus = {}

quintus.isPremium = getgenv().script_key and getgenv().premium

quintus.BuiltInRegular = Font.new(
	"rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json",
	Enum.FontWeight.Regular,
	Enum.FontStyle.Normal
)
quintus.BuiltInBold = Font.new(
	"rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json",
	Enum.FontWeight.Bold,
	Enum.FontStyle.Normal
)

local cloneref = cloneref or function(f)
	return f
end
local TweenService: TweenService = cloneref(game:GetService("TweenService"))
local UserInputService: UserInputService = cloneref(game:GetService("UserInputService"))
local TextService: TextService = cloneref(game:GetService("TextService"))
local RunService: RunService = cloneref(game:GetService("RunService"))
local Players: Players = cloneref(game:GetService("Players"))
local HttpService: HttpService = cloneref(game:GetService("HttpService"))
local TeleportService = cloneref(game:GetService("TeleportService"))
local LocalPlayer: Player = Players.LocalPlayer
local CoreGui: PlayerGui = (gethui and gethui())
	or (get_hidden_gui and get_hidden_gui())
	or cloneref(game:FindFirstChild("CoreGui"))
	or cloneref(LocalPlayer.PlayerGui)
local Mouse: Mouse = LocalPlayer:GetMouse()
local CurrentCamera: Camera = cloneref(workspace.CurrentCamera)
local ProtectGui = protect_gui or protectgui or (syn and syn.protect_gui) or function(s)
	return s
end

local OnCallbackEvent = Instance.new("BindableEvent")
local GlobalWindow = Instance.new("ScreenGui")

quintus.ManualDelay = 0.125
quintus.ManualTween = TweenInfo.new(0.125)
quintus.SlowyTween = TweenInfo.new(0.25)
quintus.UpdateMotion = LPH_NO_VIRTUALIZE(function(self, reduced)
	if reduced then
		quintus.ManualDelay = 0
		quintus.ManualTween = TweenInfo.new(0)
		quintus.SlowyTween = TweenInfo.new(0)
	else
		quintus.ManualDelay = 0.125
		quintus.ManualTween = TweenInfo.new(0.125)
		quintus.SlowyTween = TweenInfo.new(0.25)
	end
end)

quintus.WindowSizes = {
	Normal = UDim2.new(0, 556, 0, 391),
	Default = UDim2.new(0, 833, 0, 588),
}
quintus.Connections = {}
quintus.Stroke = false
quintus.StrokeFrame = false

quintus.Version = "1.0.2"
quintus.License =
	"do you know if you wake up at 3 am and go to the kitchen and scream I LOVE ALCHEMY HUB 1,000 time mysterious figure called your mom will absolutely beat the shit out of you"

quintus.SpecialAssets = {}

pcall(LPH_NO_VIRTUALIZE(function()
	if not isfolder("alchemy") then
		makefolder("alchemy")
	end

	if not isfolder("alchemy/special") then
		makefolder("alchemy/special")
	end

	if not isfile("alchemy/special/saturation_value_gradient.webp") then
		writefile(
			"alchemy/special/saturation_value_gradient.webp",
			game:HttpGet("https://raw.githubusercontent.com/x2neptunereal/Alchemy/main/ui/quintus/sat_vg.webp")
		)
	end

	quintus.SpecialAssets["#001"] = getcustomasset("alchemy/special/saturation_value_gradient.webp")
end))

------------------------

quintus.RandomString = LPH_NO_VIRTUALIZE(function()
	return string.rep(string.char(math.random(1, 7)), math.random(1, 4))
		.. string.rep(string.char(math.random(1, 7)), math.random(1, 4))
		.. string.rep(string.char(math.random(1, 7)), math.random(1, 4))
		.. string.rep(string.char(math.random(1, 7)), math.random(1, 4))
		.. string.rep(string.char(math.random(1, 7)), math.random(1, 4))
		.. string.rep(string.char(math.random(1, 7)), math.random(1, 4))
		.. string.rep(string.char(math.random(1, 7)), math.random(1, 4))
		.. string.rep(string.char(math.random(1, 7)), math.random(1, 4))
		.. string.rep(string.char(math.random(1, 7)), math.random(1, 4))
		.. string.rep(string.char(math.random(1, 7)), math.random(1, 4))
		.. string.rep(string.char(math.random(1, 7)), math.random(1, 4))
end)
	
local hi = "9d2a9ef7217a66706a0580caa4cc61c7" .. "" .. "2b2dc68e0170f886ca9192d5a5078e71"

GlobalWindow.Name = quintus.RandomString()
GlobalWindow.IgnoreGuiInset = true
GlobalWindow.ZIndexBehavior = Enum.ZIndexBehavior.Global
GlobalWindow.ResetOnSpawn = false
GlobalWindow.Parent = CoreGui

quintus.ScreenGui = GlobalWindow
quintus.Flags = {}
quintus.AccentColor = Color3.fromRGB(0, 255, 132) --Color3.fromRGB(255, 107, 0) --Color3.fromRGB(0, 255, 132)
quintus.CurrentTheme = "Dark"
quintus.ThemeColor = {
	Dark = {
		Main = Color3.fromRGB(23, 23, 23),
		Second = Color3.fromRGB(28, 28, 28),
		Third = Color3.fromRGB(36, 36, 36),
		Items = Color3.fromRGB(21, 21, 21),
		Text = Color3.fromRGB(255, 255, 255),
	},
}

quintus.Language = "English"

quintus.Keybind = "Insert"
quintus.RegisiteryColor = {}
quintus.SizeX = 556
quintus.SizeY = 396
quintus.RealSize = UDim2.new(0, quintus.SizeX, 0, quintus.SizeY)

getgenv().acm_accentcolor = quintus.AccentColor

function quintus:AddToRegisiteryColor(Element, Property)
	table.insert(quintus.RegisiteryColor, {
		v1 = Element,
		v2 = Property,
	})
end

quintus.UpdateAccentColor = LPH_NO_VIRTUALIZE(function(self, NewColor, notForce)
	if not notForce then
		quintus.AccentColor = NewColor
	end

	getgenv().acm_accentcolor = NewColor

	for i, v in next, quintus.RegisiteryColor do
		v.v1[v.v2] = (notForce and NewColor) or quintus.AccentColor
	end
end)

quintus.RegisiteryFont = {}
quintus.AllFont = {
	Gotham = {
		Rg = Enum.Font.GothamMedium,
		Bd = Enum.Font.GothamBold
	},
	FredokaOne = {
		Rg = Enum.Font.FredokaOne,
		Bd = Enum.Font.FredokaOne
	},
	SpecialElite = {
		Rg = Enum.Font.SpecialElite,
		Bd = Enum.Font.SpecialElite
	},
	Code = {
		Rg = Enum.Font.Code,
		Bd = Enum.Font.Code
	},
	Merriweather = {
		Rg = Enum.Font.Merriweather,
		Bd = Enum.Font.Merriweather
	},
}
function quintus:AddToRegisiteryFont(Element, Stage)
	local stage = Stage or "Bd"
	table.insert(quintus.RegisiteryFont, {Element, stage})
end

quintus.CurrentFont = {
	Rg = Enum.Font.GothamMedium,
	Bd = Enum.Font.GothamBold
}

quintus.UpdateFont = LPH_NO_VIRTUALIZE(function(self, font)
	if not quintus.AllFont[font] then return end

	quintus.CurrentFont = {Rg = quintus.AllFont[font].Rg, Bd = quintus.AllFont[font].Bd}
	for i, v in next, quintus.RegisiteryFont do
		pcall(function()
			local stage = v[2] or "Bd"
			if quintus.AllFont[font][stage] then
				v[1].Font = quintus.AllFont[font][stage]
			end
		end)
	end
end)


quintus.BackgroundVisible = false
quintus.BackgroundID = ""
quintus.BackgroundImage = nil
quintus.BackgroundOpacity = 0

quintus.GlobalFlags = {}
quintus.ButtonFlags = {}
local gbFlag = 0
quintus.AddGlobalFlags = function(Element)
	gbFlag = gbFlag + 1
	quintus.GlobalFlags[tostring(gbFlag)] = Element

	return Element
end

quintus.LanguageBranch = 'main'

pcall(function()
    local _, subbed = pcall(function() return game:HttpGet('https://github.com/x2neptunereal/Alchemy-Languages') end)
    local commit = subbed:find('currentOid');commit = commit and subbed:sub(commit + 13, commit + 52) or nil
    quintus.LanguageBranch = commit and #commit == 40 and commit or 'main'
end)

quintus.getFileLanguage = function(project, path)
    local languageV = (project == "Alchemy-Languages")
    local branch = (languageV and quintus.LanguageBranch) or 'main'
    local githubUrl = "https://raw.githubusercontent.com/x2neptunereal/" .. project .. "/" .. branch .. "/" .. path
    local jsdelivrUrl = "https://cdn.jsdelivr.net/gh/x2neptunereal/" .. project .. "@" .. branch .. "/" .. path

    if languageV and quintus.LanguageBranch and not(quintus.LanguageBranch == "main") and not(string.find(path, ".png")) then
        local prework = false
        local file = string.gsub(path, "/", "_")

        if not isfolder("alchemy") then
			makefolder("alchemy")
		end

		if not isfolder("alchemy/language") then
			makefolder("alchemy/language")
		end

        if isfile("alchemy/language/branch.txt") then
            if readfile("alchemy/language/branch.txt") == quintus.LanguageBranch then
                prework = true
            else
                writefile("alchemy/language/branch.txt", quintus.LanguageBranch)
            end
        else
            writefile("alchemy/language/branch.txt", quintus.LanguageBranch)
        end

        if isfile("alchemy/language/" .. file) and prework then
            return readfile("alchemy/language/" .. file)
        else
            local git_succ, git_result = pcall(function() return game:HttpGet(githubUrl) end)
            if git_succ and git_result then
                writefile("alchemy/language/" .. file, git_result)
                return git_result
            end

            local jsd_succ, jsd_result = pcall(function() return game:HttpGet(jsdelivrUrl) end)
            if jsd_succ and jsd_result then
                writefile("alchemy/language/" .. file, jsd_result)
                return jsd_result
            end
        end

        return "warn('noooo way')"
    end

    local git_succ, git_result = pcall(function() return game:HttpGet(githubUrl) end)
    if git_succ and git_result then return git_result end

    local jsd_succ, jsd_result = pcall(function() return game:HttpGet(jsdelivrUrl) end)
    if jsd_succ and jsd_result then return jsd_result end
    
    return "warn('noooo way')"
end

quintus.UpdateLanguage = LPH_NO_VIRTUALIZE(function(self, GameName)
	local languageData = loadstring(quintus.getFileLanguage('Alchemy-Languages', GameName .. "/" .. string.lower(quintus.Language) .. ".lua"))()
	for i, v in next, quintus.Flags do
		pcall(function()
			local trans = languageData[v.Topic]
			if trans then
				v:ChangeTopic(trans or v.Topic)
			end
		end)
	end
	
	for i, v in next, quintus.ButtonFlags do
		pcall(function()
			local trans = languageData[v.Topic]
			if trans then
				v:ChangeTopic(trans or v.Topic)
			end
		end)
	end
end)

quintus.UpdateLanguageGlobal = LPH_NO_VIRTUALIZE(function(self)
	local languageData = loadstring(quintus.getFileLanguage('Alchemy-Languages', "global/" .. string.lower(quintus.Language) .. ".lua"))()
	for i, v in next, quintus.GlobalFlags do
		pcall(function()
			local trans = languageData[v.Topic]
			if trans then
				v:ChangeTopic(trans or v.Topic)
			end
		end)
	end
end)

quintus.GetSortedKeys = function(tbl)
	local keys = {}
	for k in pairs(tbl) do
		table.insert(keys, k)
	end
	table.sort(keys, function(a, b)
		return tostring(a) < tostring(b)
	end)
	return keys
end

quintus.TableToString = function(tbl, indent)
	indent = indent or 0
	local result = "{\n"
	local spacing = string.rep("    ", indent + 1)
	local closingSpacing = string.rep("    ", indent)

	local sortedKeys = quintus.GetSortedKeys(tbl)

	for _, k in ipairs(sortedKeys) do
		local v = tbl[k]
		local key = string.format('["%s"]', tostring(k))

		local value
		if type(v) == "table" then
			value = quintus.TableToString(v, indent + 1)
		elseif type(v) == "string" then
			value = string.format('"%s"', v)
		else
			value = tostring(v)
		end

		result = result .. spacing .. key .. " = " .. value .. ",\n"
	end

	return result .. closingSpacing .. "}"
end

quintus.GetAllTranslateData = LPH_NO_VIRTUALIZE(function()
	local languageData = {}
	for i, v in next, quintus.Flags do
		if not languageData[v.Topic] then
			languageData[v.Topic] = v.Topic
		end
	end

	for i, v in next, quintus.ButtonFlags do
		if not languageData[v.Topic] then
			languageData[v.Topic] = v.Topic
		end
	end

	setclipboard(quintus.TableToString(languageData))
end)

quintus.GetAllGlobalTranslateData = LPH_NO_VIRTUALIZE(function()
	local languageData = {}
	for i, v in next, quintus.GlobalFlags do
		if not languageData[v.Topic] then
			languageData[v.Topic] = v.Topic
		end
	end

	setclipboard(quintus.TableToString(languageData))
end)

quintus.LoadIcon = LPH_NO_VIRTUALIZE(function()
	quintus.RobloxIcon = {
		["3d-cube-arrow-left"] = "3d-cube-arrow-left",
		["amazon"] = "amazon",
		["arm-left"] = "arm-left",
		["arm-right"] = "arm-right",
		["arrow-curl-to-left"] = "arrow-curl-to-left",
		["arrow-curl-to-right"] = "arrow-curl-to-right",
		["arrow-down-to-line"] = "arrow-down-to-line",
		["arrow-large-down"] = "arrow-large-down",
		["arrow-large-left"] = "arrow-large-left",
		["arrow-large-right"] = "arrow-large-right",
		["arrow-large-up"] = "arrow-large-up",
		["arrow-right-from-portrait-rectangle"] = "arrow-right-from-portrait-rectangle",
		["arrow-right-to-portrait-rectangle"] = "arrow-right-to-portrait-rectangle",
		["arrow-rotate-down-dashed"] = "arrow-rotate-down-dashed",
		["arrow-rotate-right"] = "arrow-rotate-right",
		["arrow-rotate-right-dashed"] = "arrow-rotate-right-dashed",
		["arrow-small-down"] = "arrow-small-down",
		["arrow-small-left"] = "arrow-small-left",
		["arrow-small-right"] = "arrow-small-right",
		["arrow-small-up"] = "arrow-small-up",
		["arrow-spin-clockwise"] = "arrow-spin-clockwise",
		["arrow-spin-clockwise-10"] = "arrow-spin-clockwise-10",
		["arrow-spin-clockwise-15"] = "arrow-spin-clockwise-15",
		["arrow-spin-clockwise-30"] = "arrow-spin-clockwise-30",
		["arrow-spin-counter-clockwise-10"] = "arrow-spin-counter-clockwise-10",
		["arrow-spin-counter-clockwise-15"] = "arrow-spin-counter-clockwise-15",
		["arrow-spin-counter-clockwise-30"] = "arrow-spin-counter-clockwise-30",
		["arrow-thick-to-left"] = "arrow-thick-to-left",
		["arrow-thick-to-right"] = "arrow-thick-to-right",
		["arrow-up-from-landscape-rectangle"] = "arrow-up-from-landscape-rectangle",
		["arrow-up-right-from-square"] = "arrow-up-right-from-square",
		["arrow-wide-short-down"] = "arrow-wide-short-down",
		["arrow-wide-short-left"] = "arrow-wide-short-left",
		["arrow-wide-short-right"] = "arrow-wide-short-right",
		["arrow-wide-short-up"] = "arrow-wide-short-up",
		["arrows-small-directional"] = "arrows-small-directional",
		["audio-wave-dotted-line"] = "audio-wave-dotted-line",
		["backpack"] = "backpack",
		["beard"] = "beard",
		["bell"] = "bell",
		["bell-clock"] = "bell-clock",
		["bell-plus"] = "bell-plus",
		["bell-slash"] = "bell-slash",
		["belt"] = "belt",
		["binoculars"] = "binoculars",
		["book-closed"] = "book-closed",
		["bookmark"] = "bookmark",
		["bow-tie"] = "bow-tie",
		["building-store"] = "building-store",
		["bullet-flying"] = "bullet-flying",
		["butterfly-wings"] = "butterfly-wings",
		["calendar"] = "calendar",
		["calendar-plus"] = "calendar-plus",
		["calendar-star"] = "calendar-star",
		["camera-small"] = "camera-small",
		["caret-small-down"] = "caret-small-down",
		["caret-small-left"] = "caret-small-left",
		["caret-small-right"] = "caret-small-right",
		["caret-small-up"] = "caret-small-up",
		["chain-link"] = "chain-link",
		["chart-four-vertical-bars"] = "chart-four-vertical-bars",
		["chart-line"] = "chart-line",
		["chart-pie"] = "chart-pie",
		["chart-scatter-plot"] = "chart-scatter-plot",
		["chart-three-vertical-bars"] = "chart-three-vertical-bars",
		["check"] = "check",
		["check-large"] = "check-large",
		["check-small"] = "check-small",
		["chevron-large-down"] = "chevron-large-down",
		["chevron-large-down-to-line"] = "chevron-large-down-to-line",
		["chevron-large-left"] = "chevron-large-left",
		["chevron-large-left-to-line"] = "chevron-large-left-to-line",
		["chevron-large-right"] = "chevron-large-right",
		["chevron-large-right-to-line"] = "chevron-large-right-to-line",
		["chevron-large-up"] = "chevron-large-up",
		["chevron-large-up-to-line"] = "chevron-large-up-to-line",
		["chevron-small-down"] = "chevron-small-down",
		["chevron-small-down-to-line"] = "chevron-small-down-to-line",
		["chevron-small-left"] = "chevron-small-left",
		["chevron-small-left-to-line"] = "chevron-small-left-to-line",
		["chevron-small-right"] = "chevron-small-right",
		["chevron-small-right-to-line"] = "chevron-small-right-to-line",
		["chevron-small-up"] = "chevron-small-up",
		["chevron-small-up-to-line"] = "chevron-small-up-to-line",
		["circle-check"] = "circle-check",
		["circle-i"] = "circle-i",
		["circle-minus"] = "circle-minus",
		["circle-person"] = "circle-person",
		["circle-person-three-horizontal-bars-wrapping-right"] = "circle-person-three-horizontal-bars-wrapping-right",
		["circle-play"] = "circle-play",
		["circle-plus"] = "circle-plus",
		["circle-question"] = "circle-question",
		["circle-slash"] = "circle-slash",
		["circle-star"] = "circle-star",
		["circle-three-dots-horizontal"] = "circle-three-dots-horizontal",
		["circle-three-dots-vertical"] = "circle-three-dots-vertical",
		["circle-x"] = "circle-x",
		["clock"] = "clock",
		["clock-dashed"] = "clock-dashed",
		["clock-spin-reverse"] = "clock-spin-reverse",
		["clock-spin-reverse-dashed"] = "clock-spin-reverse-dashed",
		["clothes-hanger"] = "clothes-hanger",
		["cloud"] = "cloud",
		["cloud-arrow-down"] = "cloud-arrow-down",
		["code"] = "code",
		["compact-makeup-brush"] = "compact-makeup-brush",
		["compass"] = "compass",
		["controller-with-cog"] = "controller-with-cog",
		["crop"] = "crop",
		["crosshairs"] = "crosshairs",
		["crosshairs-slash"] = "crosshairs-slash",
		["cube-vertexes"] = "cube-vertexes",
		["curved-rectangle-megaphone"] = "curved-rectangle-megaphone",
		["diagonal-line-pattern"] = "diagonal-line-pattern",
		["diagonal-line-pattern-sticker"] = "diagonal-line-pattern-sticker",
		["diamond-simplified"] = "diamond-simplified",
		["discord"] = "discord",
		["disguise-nose-glasses"] = "disguise-nose-glasses",
		["document-circle-slash"] = "document-circle-slash",
		["document-list-heart"] = "document-list-heart",
		["door-open-arrow-to-bottom-right"] = "door-open-arrow-to-bottom-right",
		["dress"] = "dress",
		["dual-arrows-horizontal"] = "dual-arrows-horizontal",
		["dual-arrows-to-corners"] = "dual-arrows-to-corners",
		["dual-arrows-vertical"] = "dual-arrows-vertical",
		["envelope"] = "envelope",
		["eraser"] = "eraser",
		["eye"] = "eye",
		["eye-slash"] = "eye-slash",
		["eye-with-eyeliner"] = "eye-with-eyeliner",
		["eyebrows"] = "eyebrows",
		["eyelashes"] = "eyelashes",
		["face-winking"] = "face-winking",
		["facebook"] = "facebook",
		["file-box"] = "file-box",
		["fingerprint"] = "fingerprint",
		["flag"] = "flag",
		["flame"] = "flame",
		["folder"] = "folder",
		["fountain-pen-nib"] = "fountain-pen-nib",
		["four-bars-horizontal-center-aligned"] = "four-bars-horizontal-center-aligned",
		["four-bars-horizontal-chevron-left"] = "four-bars-horizontal-chevron-left",
		["four-bars-horizontal-chevron-right"] = "four-bars-horizontal-chevron-right",
		["four-bars-horizontal-justified-aligned"] = "four-bars-horizontal-justified-aligned",
		["four-bars-horizontal-left-aligned"] = "four-bars-horizontal-left-aligned",
		["four-bars-horizontal-right-aligned"] = "four-bars-horizontal-right-aligned",
		["frame-bubble-slash"] = "frame-bubble-slash",
		["frame-bubble-soundwave"] = "frame-bubble-soundwave",
		["frame-camera"] = "frame-camera",
		["frame-camera-center"] = "frame-camera-center",
		["frame-collapsed"] = "frame-collapsed",
		["frame-corners"] = "frame-corners",
		["frame-expanded"] = "frame-expanded",
		["frame-face"] = "frame-face",
		["frame-person-torso"] = "frame-person-torso",
		["frame-record"] = "frame-record",
		["frame-single-bar-horizontal"] = "frame-single-bar-horizontal",
		["frame-soundwave"] = "frame-soundwave",
		["frame-video-camera"] = "frame-video-camera",
		["gear"] = "gear",
		["generic-dpad"] = "generic-dpad",
		["gift-box"] = "gift-box",
		["gift-card"] = "gift-card",
		["glasses"] = "glasses",
		["globe-detailed"] = "globe-detailed",
		["globe-simplified"] = "globe-simplified",
		["globe-simplipfied-speech-bubble"] = "globe-simplipfied-speech-bubble",
		["grid"] = "grid",
		["guilded"] = "guilded",
		["hack-week"] = "hack-week",
		["hammer-code"] = "hammer-code",
		["hand-curved-arrow-left"] = "hand-curved-arrow-left",
		["hand-dual-arrows"] = "hand-dual-arrows",
		["hand-ellipse"] = "hand-ellipse",
		["hand-half-ellipse"] = "hand-half-ellipse",
		["hand-two-arrows-horizontal"] = "hand-two-arrows-horizontal",
		["hashtag"] = "hashtag",
		["hat-fedora"] = "hat-fedora",
		["hat-toque"] = "hat-toque",
		["head-blank"] = "head-blank",
		["head-blush"] = "head-blush",
		["head-female"] = "head-female",
		["head-freckles"] = "head-freckles",
		["head-lips"] = "head-lips",
		["head-male"] = "head-male",
		["headphones"] = "headphones",
		["headphones-arrow-up"] = "headphones-arrow-up",
		["headphones-arrow-up-lock"] = "headphones-arrow-up-lock",
		["headphones-slash"] = "headphones-slash",
		["headphones-x"] = "headphones-x",
		["headphones-x-lock"] = "headphones-x-lock",
		["heart"] = "heart",
		["house"] = "house",
		["image"] = "image",
		["image-stacked"] = "image-stacked",
		["instagram"] = "instagram",
		["jacket"] = "jacket",
		["key"] = "key",
		["key-alt"] = "key-alt",
		["key-apostrophe"] = "key-apostrophe",
		["key-arrow-down"] = "key-arrow-down",
		["key-arrow-right"] = "key-arrow-right",
		["key-arrow-up"] = "key-arrow-up",
		["key-asterisk"] = "key-asterisk",
		["key-backspace"] = "key-backspace",
		["key-caps-lock"] = "key-caps-lock",
		["key-caret"] = "key-caret",
		["key-comma"] = "key-comma",
		["key-command"] = "key-command",
		["key-control"] = "key-control",
		["key-grave-accent"] = "key-grave-accent",
		["key-period"] = "key-period",
		["key-return"] = "key-return",
		["key-shift"] = "key-shift",
		["key-space"] = "key-space",
		["key-tab"] = "key-tab",
		["language-characters"] = "language-characters",
		["leg-left"] = "leg-left",
		["leg-right"] = "leg-right",
		["lightning-bolt"] = "lightning-bolt",
		["linkedin"] = "linkedin",
		["lips"] = "lips",
		["lipstick"] = "lipstick",
		["list-bulleted"] = "list-bulleted",
		["location-pin"] = "location-pin",
		["location-pin-map"] = "location-pin-map",
		["lock-closed"] = "lock-closed",
		["lollipop"] = "lollipop",
		["magnifying-glass"] = "magnifying-glass",
		["magnifying-glass-minus"] = "magnifying-glass-minus",
		["magnifying-glass-plus"] = "magnifying-glass-plus",
		["mascara"] = "mascara",
		["megaphone"] = "megaphone",
		["memory-card"] = "memory-card",
		["messenger"] = "messenger",
		["microphone"] = "microphone",
		["microphone-slash"] = "microphone-slash",
		["microphone-text-box"] = "microphone-text-box",
		["microphone-triangle-exclamation"] = "microphone-triangle-exclamation",
		["minus"] = "minus",
		["minus-small"] = "minus-small",
		["mirror-standing"] = "mirror-standing",
		["moments"] = "moments",
		["moon"] = "moon",
		["mouse-button-left"] = "mouse-button-left",
		["mouse-button-right"] = "mouse-button-right",
		["mouse-scrollwheel"] = "mouse-scrollwheel",
		["music-note"] = "music-note",
		["nebula"] = "nebula",
		["necklace"] = "necklace",
		["nine-dots-grid"] = "nine-dots-grid",
		["ninja"] = "ninja",
		["nose"] = "nose",
		["page"] = "page",
		["paint-brush"] = "paint-brush",
		["paint-bucket"] = "paint-bucket",
		["pants"] = "pants",
		["pants-2d-text"] = "pants-2d-text",
		["paper-airplane"] = "paper-airplane",
		["parrot"] = "parrot",
		["pause-large"] = "pause-large",
		["pause-small"] = "pause-small",
		["pencil"] = "pencil",
		["pencil-square"] = "pencil-square",
		["person"] = "person",
		["person-arrow-from-bottom-right"] = "person-arrow-from-bottom-right",
		["person-check"] = "person-check",
		["person-circle-slash"] = "person-circle-slash",
		["person-climbing"] = "person-climbing",
		["person-clock"] = "person-clock",
		["person-falling"] = "person-falling",
		["person-graduate"] = "person-graduate",
		["person-jumping"] = "person-jumping",
		["person-magnifying-glass"] = "person-magnifying-glass",
		["person-photo-camera"] = "person-photo-camera",
		["person-play"] = "person-play",
		["person-play-clock"] = "person-play-clock",
		["person-plus"] = "person-plus",
		["person-racing"] = "person-racing",
		["person-running"] = "person-running",
		["person-standing"] = "person-standing",
		["person-standing-arrow-reverse"] = "person-standing-arrow-reverse",
		["person-standing-dual-arrows-vertical"] = "person-standing-dual-arrows-vertical",
		["person-standing-gear"] = "person-standing-gear",
		["person-swimming"] = "person-swimming",
		["person-teleport"] = "person-teleport",
		["person-trash-can"] = "person-trash-can",
		["person-walking"] = "person-walking",
		["person-with-smaller-person"] = "person-with-smaller-person",
		["phone"] = "phone",
		["phone-down"] = "phone-down",
		["phone-plus"] = "phone-plus",
		["phone-volume"] = "phone-volume",
		["phone-x"] = "phone-x",
		["photo-camera"] = "photo-camera",
		["photo-camera-face"] = "photo-camera-face",
		["photo-camera-slash"] = "photo-camera-slash",
		["picture-in-picture"] = "picture-in-picture",
		["pig"] = "pig",
		["pin"] = "pin",
		["pin-slash"] = "pin-slash",
		["play-large"] = "play-large",
		["play-small"] = "play-small",
		["plus-large"] = "plus-large",
		["plus-small"] = "plus-small",
		["premium"] = "premium",
		["ps-circle"] = "ps-circle",
		["ps-dpad-down"] = "ps-dpad-down",
		["ps-dpad-left"] = "ps-dpad-left",
		["ps-dpad-right"] = "ps-dpad-right",
		["ps-dpad-up"] = "ps-dpad-up",
		["ps-l1"] = "ps-l1",
		["ps-l2"] = "ps-l2",
		["ps-l3"] = "ps-l3",
		["ps-r1"] = "ps-r1",
		["ps-r2"] = "ps-r2",
		["ps-r3"] = "ps-r3",
		["ps-square"] = "ps-square",
		["ps-stick-left"] = "ps-stick-left",
		["ps-stick-right"] = "ps-stick-right",
		["ps-triagle"] = "ps-triagle",
		["ps-x"] = "ps-x",
		["ps4-options"] = "ps4-options",
		["ps4-share"] = "ps4-share",
		["ps4-touchpad"] = "ps4-touchpad",
		["ps5-options"] = "ps5-options",
		["ps5-share"] = "ps5-share",
		["ps5-touchpad"] = "ps5-touchpad",
		["pumpkin"] = "pumpkin",
		["purse"] = "purse",
		["rectangle-list"] = "rectangle-list",
		["rectangle-numbers-counting"] = "rectangle-numbers-counting",
		["rectangle-person-with-three-horizontal-lines"] = "rectangle-person-with-three-horizontal-lines",
		["robux"] = "robux",
		["rosette-seven-point"] = "rosette-seven-point",
		["rosette-ten-point"] = "rosette-ten-point",
		["seven-point-rosette"] = "seven-point-rosette",
		["shield-check"] = "shield-check",
		["shield-lock"] = "shield-lock",
		["shirt"] = "shirt",
		["shirt-2d-text"] = "shirt-2d-text",
		["shirt-pants"] = "shirt-pants",
		["shoe-left"] = "shoe-left",
		["shoe-right"] = "shoe-right",
		["shopping-basket"] = "shopping-basket",
		["shopping-basket-check"] = "shopping-basket-check",
		["shopping-cart"] = "shopping-cart",
		["shorts"] = "shorts",
		["sidebar"] = "sidebar",
		["signal-exclamation"] = "signal-exclamation",
		["six-dots-two-column-grid"] = "six-dots-two-column-grid",
		["skip-end-large"] = "skip-end-large",
		["skip-end-small"] = "skip-end-small",
		["skip-next-large"] = "skip-next-large",
		["skip-next-small"] = "skip-next-small",
		["skip-previous-large"] = "skip-previous-large",
		["skip-previous-small"] = "skip-previous-small",
		["skip-start-large"] = "skip-start-large",
		["skip-start-small"] = "skip-start-small",
		["smartphone-portrait"] = "smartphone-portrait",
		["speaker"] = "speaker",
		["speaker-slash"] = "speaker-slash",
		["speaker-triangle-exclamation"] = "speaker-triangle-exclamation",
		["speaker-x"] = "speaker-x",
		["speech-bubble-align-center"] = "speech-bubble-align-center",
		["speech-bubble-align-left"] = "speech-bubble-align-left",
		["speech-bubble-exclamation"] = "speech-bubble-exclamation",
		["speech-bubble-round"] = "speech-bubble-round",
		["square-bone"] = "square-bone",
		["square-books"] = "square-books",
		["square-check"] = "square-check",
		["square-code"] = "square-code",
		["square-dashed-person-standing"] = "square-dashed-person-standing",
		["square-dual-arrows-horizontal"] = "square-dual-arrows-horizontal",
		["square-dual-arrows-to-corner"] = "square-dual-arrows-to-corner",
		["square-face-sound"] = "square-face-sound",
		["square-face-waving-hand"] = "square-face-waving-hand",
		["square-face-winking"] = "square-face-winking",
		["square-minus"] = "square-minus",
		["square-person"] = "square-person",
		["squares-grid-plus"] = "squares-grid-plus",
		["squares-grid-qr"] = "squares-grid-qr",
		["stacked-squares-arrow-down-left"] = "stacked-squares-arrow-down-left",
		["stacked-squares-arrow-up-right"] = "stacked-squares-arrow-up-right",
		["stacked-squares-plus"] = "stacked-squares-plus",
		["star"] = "star",
		["stop-large"] = "stop-large",
		["stop-small"] = "stop-small",
		["studio"] = "studio",
		["sun"] = "sun",
		["sweater"] = "sweater",
		["sword"] = "sword",
		["tag-sparkle"] = "tag-sparkle",
		["teletype"] = "teletype",
		["tencent-qq"] = "tencent-qq",
		["text-b-bold"] = "text-b-bold",
		["text-box-microphone"] = "text-box-microphone",
		["text-h-subscript-1"] = "text-h-subscript-1",
		["text-h-subscript-2"] = "text-h-subscript-2",
		["text-h-subscript-3"] = "text-h-subscript-3",
		["text-i-italic"] = "text-i-italic",
		["text-s-strikethrough"] = "text-s-strikethrough",
		["text-u-underline"] = "text-u-underline",
		["text-uppercase-a-lowercase-a"] = "text-uppercase-a-lowercase-a",
		["text-x-subscript-2"] = "text-x-subscript-2",
		["text-x-superscript-2"] = "text-x-superscript-2",
		["three-bars-horizontal"] = "three-bars-horizontal",
		["three-bars-horizontal-chevron-left"] = "three-bars-horizontal-chevron-left",
		["three-bars-horizontal-narrowing"] = "three-bars-horizontal-narrowing",
		["three-bars-horizontal-triangles-vertical"] = "three-bars-horizontal-triangles-vertical",
		["three-bars-vertical-triangles-horizontal"] = "three-bars-vertical-triangles-horizontal",
		["three-chevrons-enlarging-down"] = "three-chevrons-enlarging-down",
		["three-chevrons-enlarging-up"] = "three-chevrons-enlarging-up",
		["three-dots-horizontal"] = "three-dots-horizontal",
		["three-dots-vertical"] = "three-dots-vertical",
		["three-horizontal-bars-wrapping-right"] = "three-horizontal-bars-wrapping-right",
		["three-people"] = "three-people",
		["three-ring-note"] = "three-ring-note",
		["three-sliders-horizontal"] = "three-sliders-horizontal",
		["three-stacked-squares-tilted"] = "three-stacked-squares-tilted",
		["thumb-down"] = "thumb-down",
		["thumb-up"] = "thumb-up",
		["tik-tok"] = "tik-tok",
		["tilt"] = "tilt",
		["torso"] = "torso",
		["trash-can"] = "trash-can",
		["triangle-exclamation"] = "triangle-exclamation",
		["trophy"] = "trophy",
		["tshirt"] = "tshirt",
		["tshirt-2d-text"] = "tshirt-2d-text",
		["tshirt-dual-arrows"] = "tshirt-dual-arrows",
		["twitch"] = "twitch",
		["twitter"] = "twitter",
		["two-arrows-down-and-up"] = "two-arrows-down-and-up",
		["two-arrows-from-center"] = "two-arrows-from-center",
		["two-arrows-left-right"] = "two-arrows-left-right",
		["two-arrows-loop-clockwise"] = "two-arrows-loop-clockwise",
		["two-arrows-loop-clockwise-1"] = "two-arrows-loop-clockwise-1",
		["two-arrows-loop-clockwise-infinity"] = "two-arrows-loop-clockwise-infinity",
		["two-arrows-spin-clockwise"] = "two-arrows-spin-clockwise",
		["two-arrows-spin-clockwise-plus"] = "two-arrows-spin-clockwise-plus",
		["two-arrows-switch-right"] = "two-arrows-switch-right",
		["two-arrows-to-center"] = "two-arrows-to-center",
		["two-folders"] = "two-folders",
		["two-location-pins-connecting-arrow"] = "two-location-pins-connecting-arrow",
		["two-makeup-brushes"] = "two-makeup-brushes",
		["two-people"] = "two-people",
		["two-people-speech-bubble"] = "two-people-speech-bubble",
		["two-stacked-squares"] = "two-stacked-squares",
		["two-switches-horizontal"] = "two-switches-horizontal",
		["verified-backplate"] = "verified-backplate",
		["verified-check"] = "verified-check",
		["verified-mono"] = "verified-mono",
		["video-camera"] = "video-camera",
		["video-camera-arrow-to-bottom-left"] = "video-camera-arrow-to-bottom-left",
		["video-camera-arrow-to-top-right"] = "video-camera-arrow-to-top-right",
		["video-camera-slash"] = "video-camera-slash",
		["video-camera-triangle-exclamation"] = "video-camera-triangle-exclamation",
		["video-camera-x"] = "video-camera-x",
		["wallet"] = "wallet",
		["we-chat"] = "we-chat",
		["whatsapp"] = "whatsapp",
		["x"] = "x",
		["x-small"] = "x-small",
		["xbox-a"] = "xbox-a",
		["xbox-a-pressed"] = "xbox-a-pressed",
		["xbox-a-unpressed"] = "xbox-a-unpressed",
		["xbox-b"] = "xbox-b",
		["xbox-dpad"] = "xbox-dpad",
		["xbox-dpad-down"] = "xbox-dpad-down",
		["xbox-dpad-left"] = "xbox-dpad-left",
		["xbox-dpad-right"] = "xbox-dpad-right",
		["xbox-dpad-up"] = "xbox-dpad-up",
		["xbox-lb"] = "xbox-lb",
		["xbox-lt"] = "xbox-lt",
		["xbox-menu"] = "xbox-menu",
		["xbox-rb"] = "xbox-rb",
		["xbox-rt"] = "xbox-rt",
		["xbox-stick-left"] = "xbox-stick-left",
		["xbox-stick-left-directional"] = "xbox-stick-left-directional",
		["xbox-stick-left-horizontal"] = "xbox-stick-left-horizontal",
		["xbox-stick-left-vertical"] = "xbox-stick-left-vertical",
		["xbox-stick-right"] = "xbox-stick-right",
		["xbox-stick-right-directional"] = "xbox-stick-right-directional",
		["xbox-stick-right-horizontal"] = "xbox-stick-right-horizontal",
		["xbox-stick-right-vertical"] = "xbox-stick-right-vertical",
		["xbox-view"] = "xbox-view",
		["xbox-x"] = "xbox-x",
		["xbox-y"] = "xbox-y",
		["xr-headset"] = "xr-headset",
		["youtube"] = "youtube",
	}
end)

quintus.IsMouseOverFrame = LPH_NO_VIRTUALIZE(function(self, Frame)
	if not Frame then
		return
	end

	local AbsPos: Vector2, AbsSize: Vector2 = Frame.AbsolutePosition, Frame.AbsoluteSize

	if
		Mouse.X >= AbsPos.X
		and Mouse.X <= AbsPos.X + AbsSize.X
		and Mouse.Y >= AbsPos.Y
		and Mouse.Y <= AbsPos.Y + AbsSize.Y
	then
		return true
	end
end)

quintus.CreateSignal = LPH_NO_VIRTUALIZE(function(self, DefaultValue)
	local __cache = Instance.new("BindableEvent")
	local bind = {
		Value = DefaultValue,
		__event = __cache,
	}

	function bind:GetValue()
		return bind.Value
	end

	function bind:SetValue(f)
		bind.Value = f

		return __cache:Fire(f)
	end

	function bind:Connect(f)
		return __cache.Event:Connect(f)
	end

	return bind
end)

quintus.SetIconMode = LPH_NO_VIRTUALIZE(function(self, Label: TextLabel, Icon: string)
	local useBold = string.lower(string.sub(Icon, -5)) == "-bold"

	if useBold then
		Label.Text = Icon:sub(1, -6)
		Label.FontFace = quintus.BuiltInBold
	else
		Label.Text = Icon
		Label.FontFace = quintus.BuiltInRegular
	end
end)

quintus.IsStudio = RunService:IsStudio()
quintus.IsMobile = UserInputService.TouchEnabled

local Palette = {
	Color3.fromRGB(255, 120, 120),
	Color3.fromRGB(255, 188, 120),
	Color3.fromRGB(255, 246, 120),
	Color3.fromRGB(152, 255, 120),
	Color3.fromRGB(120, 255, 201),
	Color3.fromRGB(120, 233, 255),
	Color3.fromRGB(120, 172, 255),
	Color3.fromRGB(165, 120, 255),
	Color3.fromRGB(255, 120, 237),
}
local count = #Palette
local speed = 3

quintus.Rainbow = Palette[1]  -- the variable that loops

RunService.Heartbeat:Connect(function()
	local pos = (os.clock() * speed) % count
	local i = math.floor(pos) + 1
	local nextI = (i % count) + 1
	local alpha = pos - math.floor(pos)
	quintus.Rainbow = Palette[i]:Lerp(Palette[nextI], alpha)
end)

quintus.Clean = LPH_NO_VIRTUALIZE(function(self, Connection)
	local Table = {
		Connection = Connection,
		Destroy = function()
			if typeof(Connection) == "thread" then
				pcall(task.cancel, Connection)
			elseif typeof(Connection) == "Instance" and Connection.Parent then
				Connection:Destroy()
			elseif typeof(Connection) == "RBXScriptConnection" and Connection.Connected then
				Connection:Disconnect()
			elseif typeof(Connection) == "function" then
				pcall(Connection)
			end
		end
	}
	table.insert(self.Connections, Table)
	return Table
end)

quintus.Stopped = false
quintus.Stop = LPH_NO_VIRTUALIZE(function(self)
	for _, v in self.Connections do
		v:Destroy()
	end
	table.clear(self.Connections)

	quintus.Stopped = true
	task.wait(0.05)
	
	for _, v in quintus.Flags do
		if v.SetToggle then
			v:SetValue(false)
		end
	end
	GlobalWindow:Destroy()
end)

quintus.CreateInput = LPH_NO_VIRTUALIZE(function(self, Frame, Callback, notFull)
	local Button = Instance.new("ImageButton", Frame)

	Button.AnchorPoint = Vector2.new(0.5, 0.5)
	Button.Position = UDim2.new(0.5, 0, 0.5, 0)
	Button.ZIndex = Frame.ZIndex + 10
	Button.Size = notFull and UDim2.fromScale(0.5, 1) or UDim2.fromScale(1, 1)
	Button.BackgroundTransparency = 1
	Button.ImageTransparency = 1
	Button.Image = "rbxasset://textuers/translateIcon.png"

	if Callback then
		return Button, quintus:Clean(Button.MouseButton1Click:Connect(Callback)).Connection
	end

	return Button
end)

quintus.PlayAnimate = LPH_NO_VIRTUALIZE(function(Self, Info, Property)
	local Tween = TweenService:Create(Self, Info or TweenInfo.new(0.25), Property)

	Tween:Play()

	return Tween
end)

quintus.TabVerm = {}
quintus.ShowTabLabel = false
quintus.UpdateShowTabLabel = LPH_NO_VIRTUALIZE(function(self)
	local show = quintus.ShowTabLabel
	if #quintus.TabVerm == 0 then return end
	for i, v in pairs(quintus.TabVerm) do
		v.Label.Visible = show

		if show then
			quintus.PlayAnimate(v.Icon, quintus.ManualTween, {
				Position = UDim2.new(0.5, 0, 0.349999994, 0),
				Size = UDim2.new(0, 20, 0, 20)
			})

			quintus.PlayAnimate(v, quintus.ManualTween, {
				Size = UDim2.new(0, 50, 0, 37)
			})
		else
			quintus.PlayAnimate(v.Icon, quintus.ManualTween, {
				Position = UDim2.new(0.5, 0, 0.5, 0),
				Size = UDim2.new(0, 23, 0, 23)
			})

			quintus.PlayAnimate(v, quintus.ManualTween, {
				Size = UDim2.new(0, 45, 0, 32)
			})
		end
	end
end)

quintus.Drag = LPH_NO_VIRTUALIZE(function(InputFrame: Frame, MoveFrame: Frame, Speed: number)
	local dragToggle: boolean = false
	local dragStart: Vector3 = nil
	local startPos: UDim2 = nil
	local Tween = TweenInfo.new(Speed)

	local updateInput = function(input)
		local delta = input.Position - dragStart
		local position =
			UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)

		quintus.PlayAnimate(MoveFrame, Tween, {
			Position = position,
		})
	end

	quintus:Clean(InputFrame.InputBegan:Connect(function(input)
		if
			input.UserInputType == Enum.UserInputType.MouseButton1
			or input.UserInputType == Enum.UserInputType.Touch
		then
			dragToggle = true
			dragStart = input.Position
			startPos = MoveFrame.Position

			local input_end
			input_end = input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragToggle = false

					input_end:Disconnect()
				end
			end)
		end
	end))

	quintus:Clean(UserInputService.InputChanged:Connect(function(input)
		if
			input.UserInputType == Enum.UserInputType.MouseMovement
			or input.UserInputType == Enum.UserInputType.Touch
		then
			if dragToggle then
				updateInput(input)
			end
		end
	end))
end)

quintus.ProcessParams = LPH_NO_VIRTUALIZE(function(self, Params, Fixed)
	Params = Params or {}

	local k = Params or {}

	for i, v in next, Fixed do
		k[i] = Params[i] or v
	end

	table.clear(Fixed)

	return k
end)

local EmptyFunction = function() end

function quintus:CreateOption(Label: TextLabel)
	local Option = {
		Signal = quintus:CreateSignal(false),
	}

	local OptionFrame = Instance.new("Frame")
	local UIStroke = Instance.new("UIStroke")
	local UICorner = Instance.new("UICorner")
	local ElementFame = Instance.new("Frame")
	local UIListLayout = Instance.new("UIListLayout")
	local SpaceFrame = Instance.new("Frame")
	local UICorner_2 = Instance.new("UICorner")

	OptionFrame.Name = "OptionFrame"
	OptionFrame.Parent = nil
	OptionFrame.AnchorPoint = Vector2.new(0.5, 0)
	OptionFrame.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Second
	OptionFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	OptionFrame.BorderSizePixel = 0
	OptionFrame.Position = UDim2.new(255, 0, 255, 0)
	OptionFrame.Size = UDim2.new(0, 198, 0, 0)
	OptionFrame.ZIndex = Label.ZIndex + 45

	UIStroke.Color = quintus.ThemeColor[quintus.CurrentTheme].Third
	UIStroke.Parent = OptionFrame
	UIStroke.Transparency = (quintus.Stroke and 0) or 1

	UICorner.Parent = OptionFrame

	ElementFame.Name = "ElementFame"
	ElementFame.Parent = OptionFrame
	ElementFame.AnchorPoint = Vector2.new(0.5, 0.5)
	ElementFame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ElementFame.BackgroundTransparency = 1.000
	ElementFame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ElementFame.BorderSizePixel = 0
	ElementFame.ClipsDescendants = true
	ElementFame.Position = UDim2.new(0.5, 0, 0.5, 0)
	ElementFame.Size = UDim2.new(1, 0, 1, -5)
	ElementFame.ZIndex = Label.ZIndex + 46

	UIListLayout.Parent = ElementFame
	UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Padding = UDim.new(0, 5)

	SpaceFrame.Name = "SpaceFrame"
	SpaceFrame.Parent = ElementFame
	SpaceFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	SpaceFrame.BackgroundTransparency = 1.000
	SpaceFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	SpaceFrame.BorderSizePixel = 0

	UICorner_2.CornerRadius = UDim.new(1, 0)
	UICorner_2.Parent = ElementFame

	function Option:GetRenderState()
		return Option.Signal:GetValue()
	end

	Option.SetRender = LPH_NO_VIRTUALIZE(function(self, Value)
		Option.Signal:SetValue(Value)

		if Value then
			OptionFrame.Visible = true
			OptionFrame.Parent = quintus.ScreenGui
			OptionFrame.Position = UDim2.fromOffset(Label.AbsolutePosition.X + 122, Label.AbsolutePosition.Y + 85)
			OptionFrame.Size = UDim2.new(0, 198, 0, UIListLayout.AbsoluteContentSize.Y + 10)

			quintus.PlayAnimate(OptionFrame, quintus.ManualTween, {
				BackgroundTransparency = 0,
			})

			quintus.PlayAnimate(OptionFrame, quintus.SlowyTween, {
				Size = UDim2.new(0, 198, 0, UIListLayout.AbsoluteContentSize.Y + 10),
				Position = UDim2.fromOffset(Label.AbsolutePosition.X + 122, Label.AbsolutePosition.Y + 75),
			})

			quintus.PlayAnimate(UIStroke, quintus.ManualTween, {
				Transparency = (quintus.Stroke and 0) or 1
			})
		else
			quintus.PlayAnimate(OptionFrame, quintus.ManualTween, {
				BackgroundTransparency = 1,
			})

			quintus.PlayAnimate(OptionFrame, quintus.SlowyTween, {
				Position = UDim2.fromOffset(Label.AbsolutePosition.X + 122, Label.AbsolutePosition.Y + 85),
				Size = UDim2.new(0, 198, 0, UIListLayout.AbsoluteContentSize.Y),
			})

			quintus.PlayAnimate(UIStroke, quintus.ManualTween, {
				Transparency = 1,
			})

			task.delay(0.125, function()
				if not Option.Signal:GetValue() then
					OptionFrame.Visible = false
					OptionFrame.Parent = nil
				end
			end)
		end
	end)

	Option:SetRender(false)

	local HoldingSignal

	local Bth = quintus:CreateInput(
		Label,
		LPH_NO_VIRTUALIZE(function()
			if HoldingSignal then
				HoldingSignal:Disconnect()
				HoldingSignal = nil
			end

			Option:SetRender(true)

			HoldingSignal = self:Clean(UserInputService.InputBegan:Connect(function(Input)
				if
					Input.UserInputType == Enum.UserInputType.Touch
					or Input.UserInputType == Enum.UserInputType.MouseButton1
				then
					if
						not quintus:IsMouseOverFrame(OptionFrame) and not quintus:IsMouseOverFrame(Label)
					then
						Option:SetRender(false)

						if HoldingSignal then
							HoldingSignal:Disconnect()
							HoldingSignal = nil
						end
					end
				end
			end)).Connection
		end)
	)

	self:Clean(Bth.MouseEnter:Connect(LPH_NO_VIRTUALIZE(function()
		quintus.PlayAnimate(Label, quintus.ManualTween, {
			TextTransparency = 0.25,
		})
	end)))

	self:Clean(Bth.MouseLeave:Connect(LPH_NO_VIRTUALIZE(function()
		quintus.PlayAnimate(Label, quintus.ManualTween, {
			TextTransparency = 0.500,
		})
	end)))

	Option.Option = quintus:RegisiterItems(ElementFame, Option.Signal)

	return Option
end

quintus.Rounding = LPH_NO_VIRTUALIZE(function(num: number, numDecimalPlaces: number)
	local mult: number = 10 ^ (numDecimalPlaces or 0)
	return math.floor(num * mult + 0.5) / mult
end)

local MaxDropdownHeight = 200
local twin2 = TweenInfo.new(0.75, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)

function quintus:CreateDropdown(MainBlock: Frame, Arrow: TextLabel, SearchBar: boolean)
	local Dropdown = {}
	local DropdownFrame = Instance.new("Frame")
	local UIStroke = Instance.new("UIStroke")
	local UICorner = Instance.new("UICorner")
	local ScrollingFrame = Instance.new("ScrollingFrame")
	local UIListLayout = Instance.new("UIListLayout")

	DropdownFrame.Name = "DropdownFrame"
	DropdownFrame.AnchorPoint = Vector2.new(0.5, 0)
	DropdownFrame.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Main
	DropdownFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	DropdownFrame.BorderSizePixel = 0
	DropdownFrame.ClipsDescendants = false
	DropdownFrame.Position = UDim2.new(255, 0, 255, 0)
	DropdownFrame.Size = UDim2.new(0, 198, 0, 100)
	DropdownFrame.ZIndex = MainBlock.ZIndex + 65 + 200

	UIStroke.Color = quintus.ThemeColor[quintus.CurrentTheme].Third
	UIStroke.Parent = DropdownFrame
	UIStroke.Transparency = (quintus.Stroke and 0) or 1

	UICorner.Parent = DropdownFrame
	UICorner.CornerRadius = UDim.new(0, 6)

	ScrollingFrame.Parent = DropdownFrame
	ScrollingFrame.Active = true
	ScrollingFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	ScrollingFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ScrollingFrame.BackgroundTransparency = 1.000
	ScrollingFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ScrollingFrame.BorderSizePixel = 0
	ScrollingFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
	ScrollingFrame.Size = UDim2.new(1, -15, 1, -5)
	ScrollingFrame.ZIndex = MainBlock.ZIndex + 66 + 200
	ScrollingFrame.ScrollBarThickness = 0

	UIListLayout.Parent = ScrollingFrame
	UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.Padding = UDim.new(0, 1)

	if SearchBar then
		local SearchFrame = Instance.new("Frame")
		local InnerSearchFrame = Instance.new("Frame")
		local UIStroke = Instance.new("UIStroke")
		local UICorner = Instance.new("UICorner")
		local TextBox = Instance.new("TextBox")

		SearchFrame.Name = "SearchFrame"
		SearchFrame.Parent = DropdownFrame
		SearchFrame.AnchorPoint = Vector2.new(0.5, 1)
		SearchFrame.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Main
		SearchFrame.BackgroundTransparency = 1.000
		SearchFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		SearchFrame.BorderSizePixel = 0
		SearchFrame.Position = UDim2.new(0.5, 0, 0, 5)
		SearchFrame.Rotation = 0.150
		SearchFrame.Size = UDim2.new(0, 190, 0, 45)
		SearchFrame.ZIndex = MainBlock.ZIndex + 45 + 200

		InnerSearchFrame.Name = "InnerSearchFrame"
		InnerSearchFrame.Parent = SearchFrame
		InnerSearchFrame.AnchorPoint = Vector2.new(0.5, 0.5)
		InnerSearchFrame.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Main
		InnerSearchFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		InnerSearchFrame.BorderSizePixel = 0
		InnerSearchFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
		InnerSearchFrame.Rotation = 0.0001
		InnerSearchFrame.Size = UDim2.new(1, -1, 0, 26)
		InnerSearchFrame.ZIndex = 125 + 200
		InnerSearchFrame.ClipsDescendants = true

		UIStroke.Color = quintus.ThemeColor[quintus.CurrentTheme].Third
		UIStroke.Parent = InnerSearchFrame
		UIStroke.Transparency = (quintus.Stroke and 0) or 1

		UICorner.Parent = InnerSearchFrame

		TextBox.Parent = SearchFrame
		TextBox.AnchorPoint = Vector2.new(0.5, 0.5)
		TextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextBox.BackgroundTransparency = 1.000
		TextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextBox.BorderSizePixel = 0
		TextBox.Position = UDim2.new(0.5, 0, 0.5, 0)
		TextBox.Size = UDim2.new(1, -20, 1, -5)
		TextBox.ZIndex = MainBlock.ZIndex + 126 + 200
		TextBox.ClearTextOnFocus = false
		TextBox.Font = quintus.CurrentFont.Rg
		TextBox.PlaceholderColor3 = Color3.fromRGB(141, 141, 141)
		TextBox.PlaceholderText = "Search ..."
		TextBox.Text = ""
		TextBox.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
		TextBox.TextSize = 12.000
		TextBox.TextTransparency = 0.250
		TextBox.TextXAlignment = Enum.TextXAlignment.Left

		quintus:AddToRegisiteryFont(TextBox, "Rg")

		self:Clean(TextBox:GetPropertyChangedSignal("Text"):Connect(LPH_NO_VIRTUALIZE(function()
			local data = TextBox.Text

			if data:byte() then
				for i, v in next, ScrollingFrame:GetChildren() do
					if v:IsA("Frame") then
						local att = v:GetAttribute("Data")
						if string.find(att:lower(), data:lower(), 1, true) then
							v.Visible = true
						else
							v.Visible = false
						end
					end
				end
			else
				for i, v in next, ScrollingFrame:GetChildren() do
					if v:IsA("Frame") then
						v.Visible = true
					end
				end
			end
		end)))

		Dropdown.SearchBarRenderer = LPH_NO_VIRTUALIZE(function(val)
			if val then
				quintus.PlayAnimate(InnerSearchFrame, quintus.SlowyTween, {
					BackgroundTransparency = 0,
					Size = UDim2.new(1, -1, 0, 26),
					Position = UDim2.new(0.5, 0, 0.5, 0),
				})

				quintus.PlayAnimate(UIStroke, twin2, {
					Transparency = (quintus.Stroke and 0) or 1
				})

				quintus.PlayAnimate(TextBox, twin2, {
					TextTransparency = 0.250,
				})
			else
				quintus.PlayAnimate(InnerSearchFrame, quintus.SlowyTween, {
					BackgroundTransparency = 1,
					Position = UDim2.new(0.5, 0, 0.5, -5),
				})

				quintus.PlayAnimate(UIStroke, quintus.ManualTween, {
					Transparency = 1,
				})

				quintus.PlayAnimate(TextBox, quintus.ManualTween, {
					TextTransparency = 1,
				})
			end
		end)

		Dropdown.SearchBarRenderer(false)
	end

	Dropdown.Signal = self:Clean(UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(LPH_NO_VIRTUALIZE(function()
		ScrollingFrame.CanvasSize = UDim2.fromOffset(0, UIListLayout.AbsoluteContentSize.Y)
	end))).Connection

	Dropdown.VisibleSignal = self:Clean(DropdownFrame:GetPropertyChangedSignal("BackgroundTransparency"):Connect(LPH_NO_VIRTUALIZE(function()
		if DropdownFrame.BackgroundTransparency > 0.9 then
			DropdownFrame.Visible = false
			DropdownFrame.Parent = nil
		else
			DropdownFrame.Visible = true
			DropdownFrame.Parent = quintus.ScreenGui
		end
	end))).Connection

	local uper = 5

	Dropdown.SetRender = LPH_NO_VIRTUALIZE(function(value)
		local size_x = math.min(MainBlock.AbsoluteSize.X, 350)

		if Dropdown.SearchBarRenderer then
			Dropdown.SearchBarRenderer(value)
		end

		if value then
			if Dropdown.AutoUpdate then
				task.wait()
				Dropdown:Generate()
			end

			DropdownFrame.Position = UDim2.fromOffset(
				MainBlock.AbsolutePosition.X + (size_x / 2),
				(MainBlock.AbsolutePosition.Y + 80 + uper)
			)
			DropdownFrame.Size =
				UDim2.new(0, size_x, 0, math.clamp(UIListLayout.AbsoluteContentSize.Y + 7, 10, MaxDropdownHeight))

			quintus.PlayAnimate(DropdownFrame, quintus.SlowyTween, {
				BackgroundTransparency = 0,
				Size = UDim2.new(
					0,
					size_x,
					0,
					math.clamp(UIListLayout.AbsoluteContentSize.Y + 7, 10, MaxDropdownHeight)
				),
				Position = UDim2.fromOffset(
					MainBlock.AbsolutePosition.X + (size_x / 2),
					(MainBlock.AbsolutePosition.Y + 80)
				),
			})

			quintus.PlayAnimate(UIStroke, quintus.ManualTween, {
				Transparency = (quintus.Stroke and 0) or 1
			})

			quintus.PlayAnimate(Arrow, quintus.SlowyTween, {
				Rotation = 180,
			})

			--[[if not Dropdown.Multi then
				quintus.PlayAnimate(Arrow, quintus.SlowyTween, {
					Rotation = 180,
				})
			else
				quintus.PlayAnimate(Arrow, quintus.SlowyTween, {
					Rotation = 0,
				})
			end]]

			for i, v in next, ScrollingFrame:GetChildren() do
				if v:IsA("Frame") then
					if Dropdown.AutoUpdate then
						v.TextButton.TextTransparency = 1
					end

					quintus.PlayAnimate(v.TextButton, quintus.SlowyTween, {
						TextTransparency = (v.TextButton:GetAttribute("Value") and 0.25) or 0.5,
					})
				end
			end
		else
			for i, v in next, ScrollingFrame:GetChildren() do
				if v:IsA("Frame") then
					quintus.PlayAnimate(v.TextButton, quintus.SlowyTween, {
						TextTransparency = 1,
					})
				end
			end

			quintus.PlayAnimate(Arrow, quintus.SlowyTween, {
				Rotation = 0,
			})

			quintus.PlayAnimate(DropdownFrame, quintus.SlowyTween, {
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(
					MainBlock.AbsolutePosition.X + (size_x / 2),
					(MainBlock.AbsolutePosition.Y + 80 + uper)
				),
			})

			quintus.PlayAnimate(UIStroke, quintus.ManualTween, {
				Transparency = 1,
			})
		end
	end)

	Dropdown.AutoUpdate = false
	Dropdown.Values = {}
	Dropdown.Default = nil
	Dropdown.Multi = false
	Dropdown.Callback = EmptyFunction

	Dropdown.SetRender(false)

	Dropdown.SecureSignal = nil

	Dropdown.GarbageSignals = {}

	Dropdown.IsMatch = LPH_NO_VIRTUALIZE(function(v1)
		if typeof(Dropdown.Default) == "table" then
			if Dropdown.Default[v1] or table.find(Dropdown.Default, v1) then
				return true
			end
		end

		if Dropdown.Default == v1 then
			return true
		end
	end)

	function Dropdown:Generate()
		for i, v in next, ScrollingFrame:GetChildren() do
			if v:IsA("Frame") then
				v:Destroy()
			end
		end

		for i, v in next, Dropdown.GarbageSignals do
			if v then
				v:Disconnect()
			end
		end

		table.clear(Dropdown.GarbageSignals)

		local Lastone

		for i, tarData in Dropdown.Values do
			local Target, TargetImage
			if typeof(tarData) == "table" then
				Target = tarData[1]
				TargetImage = tarData[2]
			else
				Target = tarData
			end

			local DropFrame = Instance.new("Frame")

			DropFrame.Parent = ScrollingFrame
			DropFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			DropFrame.BackgroundTransparency = 1.000
			DropFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
			DropFrame.BorderSizePixel = 0
			DropFrame.Size = UDim2.new(1, -2, 0, 15)
			DropFrame.ZIndex = MainBlock.ZIndex + 68 + 200
			DropFrame:SetAttribute("Data", Target)

			local DropImage = Instance.new("ImageLabel")
			local UICorner = Instance.new("UICorner")
			
			UICorner.CornerRadius = UDim.new(0, 2)
			UICorner.Parent = DropImage

			DropImage.Parent = DropFrame
			DropImage.AnchorPoint = Vector2.new(0.5, 0.5)
			DropImage.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			DropImage.BackgroundTransparency = 1.000
			DropImage.BorderColor3 = Color3.fromRGB(0, 0, 0)
			DropImage.BorderSizePixel = 0
			DropImage.Position = UDim2.new(0, 6, 0.5, 0)
			DropImage.Size = UDim2.new(0, 14, 0, 14)
			DropImage.ZIndex = MainBlock.ZIndex + 68 + 200 + 1
			DropImage.Image = TargetImage or ""
			DropImage.ScaleType = Enum.ScaleType.Fit
			DropImage.Visible = TargetImage

			local TextButton = Instance.new("TextButton")

			TextButton.Name = "TextButton"
			TextButton.Parent = DropFrame
			TextButton.AnchorPoint = Vector2.new(0, 0.5)
			TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			TextButton.BackgroundTransparency = 1.000
			TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
			TextButton.BorderSizePixel = 0
			TextButton.Size = TargetImage and UDim2.new(1, -8, 1, 0) or UDim2.new(1, -2, 1, 0)
			TextButton.ZIndex = MainBlock.ZIndex + 68 + 200 + 1
			TextButton.Font = quintus.CurrentFont.Bd
			TextButton.Text = tostring(Target)
			TextButton.Position = TargetImage and UDim2.new(0, 16, 0.5, 0) or UDim2.new(0, 0, 0.5, 0)
			TextButton.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
			TextButton.TextSize = 12.000
			TextButton.TextStrokeTransparency = 0.750
			TextButton.TextTransparency = 1
			TextButton.TextXAlignment = Enum.TextXAlignment.Left

			quintus:AddToRegisiteryFont(TextButton, "Bd")

			if Dropdown.Multi then
				local IsDefault = Dropdown.IsMatch(Target)

				if IsDefault then
					TextButton.TextTransparency = 0.25
					TextButton:SetAttribute("Value", true)
				else
					TextButton.TextTransparency = 0.500
					TextButton:SetAttribute("Value", false)
				end

				table.insert(
					Dropdown.GarbageSignals,
					TextButton.MouseButton1Click:Connect(LPH_NO_VIRTUALIZE(function()
						Dropdown.Default[Target] = not Dropdown.Default[Target]

						if Dropdown.Default[Target] then
							TextButton.TextTransparency = 0.25
							TextButton:SetAttribute("Value", true)
						else
							TextButton.TextTransparency = 0.500
							TextButton:SetAttribute("Value", false)
						end

						Dropdown.Callback(Dropdown.Default)
					end))
				)
			else
				local IsDefault = Dropdown.IsMatch(Target)

				if IsDefault then
					TextButton.TextTransparency = 0.25
					TextButton:SetAttribute("Value", true)
					Lastone = TextButton
				else
					TextButton.TextTransparency = 0.500
					TextButton:SetAttribute("Value", false)
				end

				table.insert(
					Dropdown.GarbageSignals,
					TextButton.MouseButton1Click:Connect(LPH_NO_VIRTUALIZE(function()
						if Lastone then
							Lastone.TextTransparency = 0.500
							Lastone:SetAttribute("Value", false)
						end

						TextButton.TextTransparency = 0.25
						TextButton:SetAttribute("Value", true)
						Dropdown.Default = Target
						Lastone = TextButton

						Dropdown.Callback(Dropdown.Default)
					end))
				)
			end
		end
	end

	quintus:CreateInput(MainBlock, function()
		if Dropdown.SecureSignal then
			Dropdown.SecureSignal:Disconnect()
			Dropdown.SecureSignal = nil
		end

		Dropdown.SetRender(true)

		Dropdown.SecureSignal = quintus:Clean(UserInputService.InputBegan:Connect(LPH_NO_VIRTUALIZE(function(input)
			if
				input.UserInputType == Enum.UserInputType.MouseButton1
				or input.UserInputType == Enum.UserInputType.Touch
			then
				if
					not quintus:IsMouseOverFrame(MainBlock)
					and not quintus:IsMouseOverFrame(DropdownFrame)
				then
					Dropdown.SetRender(false)

					if Dropdown.SecureSignal then
						Dropdown.SecureSignal:Disconnect()
						Dropdown.SecureSignal = nil
					end
				end
			end
		end))).Connection
	end)

	function Dropdown:SetValues(s)
		Dropdown.Values = s

		if not Dropdown.AutoUpdate then
			Dropdown:Generate()
		end
	end

	function Dropdown:SetDefault(s)
		if typeof(s) == "table" then
			local data = {}

			for i, v in next, s do
				if typeof(v) == "boolean" and typeof(i) ~= "number" then
					data[i] = v
				else
					data[v] = true
				end
			end

			Dropdown.Default = data
		else
			Dropdown.Default = s
		end
	end

	return Dropdown
end

function quintus:CreateColorPicker(TargetBlock: Frame)
	local ColorPicker = {}
	local ColorPickerFrame = Instance.new("Frame")
	local UIStroke = Instance.new("UIStroke")
	local UICorner = Instance.new("UICorner")
	local SatVibMap = Instance.new("ImageLabel")
	local UIStroke_2 = Instance.new("UIStroke")
	local CircleIcon = Instance.new("TextLabel")
	local ColorHexMap = Instance.new("Frame")
	local UIStroke_3 = Instance.new("UIStroke")
	local UIGradient = Instance.new("UIGradient")
	local ColorSelection = Instance.new("Frame")
	local UIStroke_4 = Instance.new("UIStroke")
	local HexCodeFrame = Instance.new("Frame")
	local UICorner_2 = Instance.new("UICorner")
	local UIStroke_5 = Instance.new("UIStroke")
	local HexCodeValue = Instance.new("TextLabel")
	local BlockRFrame = Instance.new("Frame")
	local UICorner_3 = Instance.new("UICorner")
	local UIStroke_6 = Instance.new("UIStroke")
	local CodeRValue = Instance.new("TextLabel")
	local BlockGFrame = Instance.new("Frame")
	local UICorner_4 = Instance.new("UICorner")
	local UIStroke_7 = Instance.new("UIStroke")
	local CodeGValue = Instance.new("TextLabel")
	local BlockBFrame = Instance.new("Frame")
	local UICorner_5 = Instance.new("UICorner")
	local UIStroke_8 = Instance.new("UIStroke")
	local CodeBValue = Instance.new("TextLabel")

	ColorPickerFrame.Name = "ColorPickerFrame"
	ColorPickerFrame.Parent = quintus.ScreenGui
	ColorPickerFrame.AnchorPoint = Vector2.new(0.5, 0)
	ColorPickerFrame.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Main
	ColorPickerFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ColorPickerFrame.BorderSizePixel = 0
	ColorPickerFrame.Position = UDim2.new(255, 2, 255, 2)
	ColorPickerFrame.Size = UDim2.new(0, 180, 0, 195)
	ColorPickerFrame.Active = true
	ColorPickerFrame.ZIndex = TargetBlock.ZIndex + 45 + 200

	UIStroke.Color = quintus.ThemeColor[quintus.CurrentTheme].Third
	UIStroke.Parent = ColorPickerFrame
	UIStroke.Transparency = (quintus.Stroke and 0) or 1

	UICorner.Parent = ColorPickerFrame

	SatVibMap.Name = "SatVibMap"
	SatVibMap.Parent = ColorPickerFrame
	SatVibMap.BackgroundColor3 = Color3.fromRGB(255, 0, 4)
	SatVibMap.BorderColor3 = Color3.fromRGB(0, 0, 0)
	SatVibMap.BorderSizePixel = 0
	SatVibMap.Position = UDim2.new(0, 10, 0, 10)
	SatVibMap.Size = UDim2.new(0, 140, 0, 140)
	SatVibMap.ZIndex = TargetBlock.ZIndex + 46 + 200
	SatVibMap.Image = quintus.SpecialAssets["#001"]

	UIStroke_2.Color = quintus.ThemeColor[quintus.CurrentTheme].Third
	UIStroke_2.Parent = SatVibMap
	UIStroke_2.Transparency = (quintus.Stroke and 0) or 1

	CircleIcon.Name = "CircleIcon"
	CircleIcon.Parent = SatVibMap
	CircleIcon.AnchorPoint = Vector2.new(0.5, 0.5)
	CircleIcon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	CircleIcon.BackgroundTransparency = 1.000
	CircleIcon.BorderColor3 = Color3.fromRGB(0, 0, 0)
	CircleIcon.BorderSizePixel = 0
	CircleIcon.Position = UDim2.new(0.5, 0, 0.5, 0)
	CircleIcon.Size = UDim2.new(0, 11, 0, 11)
	CircleIcon.SizeConstraint = Enum.SizeConstraint.RelativeYY
	CircleIcon.ZIndex = TargetBlock.ZIndex + 47 + 200
	CircleIcon.FontFace = quintus.BuiltInRegular
	CircleIcon.Text = "circle-plus"
	CircleIcon.TextColor3 = Color3.fromRGB(0, 0, 0)
	CircleIcon.TextScaled = true
	CircleIcon.TextSize = 14.000
	CircleIcon.TextTransparency = 0.500
	CircleIcon.TextWrapped = true

	ColorHexMap.Name = "ColorHexMap"
	ColorHexMap.Parent = ColorPickerFrame
	ColorHexMap.AnchorPoint = Vector2.new(1, 0)
	ColorHexMap.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ColorHexMap.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ColorHexMap.BorderSizePixel = 0
	ColorHexMap.Position = UDim2.new(1, -10, 0, 10)
	ColorHexMap.Size = UDim2.new(0, 15, 0, 140)
	ColorHexMap.ZIndex = TargetBlock.ZIndex + 46 + 200

	UIStroke_3.Color = quintus.ThemeColor[quintus.CurrentTheme].Third
	UIStroke_3.Parent = ColorHexMap
	UIStroke_3.Transparency = (quintus.Stroke and 0) or 1

	UIGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
		ColorSequenceKeypoint.new(0.10, Color3.fromRGB(255, 153, 0)),
		ColorSequenceKeypoint.new(0.20, Color3.fromRGB(203, 255, 0)),
		ColorSequenceKeypoint.new(0.30, Color3.fromRGB(50, 255, 0)),
		ColorSequenceKeypoint.new(0.40, Color3.fromRGB(0, 255, 102)),
		ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
		ColorSequenceKeypoint.new(0.60, Color3.fromRGB(0, 101, 255)),
		ColorSequenceKeypoint.new(0.70, Color3.fromRGB(50, 0, 255)),
		ColorSequenceKeypoint.new(0.80, Color3.fromRGB(204, 0, 255)),
		ColorSequenceKeypoint.new(0.90, Color3.fromRGB(255, 0, 153)),
		ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0)),
	})
	UIGradient.Rotation = 90
	UIGradient.Parent = ColorHexMap

	ColorSelection.Name = "ColorSelection"
	ColorSelection.Parent = ColorHexMap
	ColorSelection.AnchorPoint = Vector2.new(0.5, 0)
	ColorSelection.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ColorSelection.BackgroundTransparency = 1.000
	ColorSelection.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ColorSelection.BorderSizePixel = 0
	ColorSelection.Position = UDim2.new(0.5, 0, 0.5, 0)
	ColorSelection.Size = UDim2.new(1, 0, 0, 3)
	ColorSelection.ZIndex = TargetBlock.ZIndex + 47 + 200

	UIStroke_4.Color = quintus.ThemeColor[quintus.CurrentTheme].Third
	UIStroke_4.Parent = ColorSelection
	UIStroke_4.Transparency = (quintus.Stroke and 0) or 1

	HexCodeFrame.Name = "HexCodeFrame"
	HexCodeFrame.Parent = ColorPickerFrame
	HexCodeFrame.AnchorPoint = Vector2.new(0.5, 1)
	HexCodeFrame.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Items
	HexCodeFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	HexCodeFrame.BorderSizePixel = 0
	HexCodeFrame.Position = UDim2.new(0.5, 0, 1, -7)
	HexCodeFrame.Size = UDim2.new(1, -20, 0, 15)
	HexCodeFrame.ZIndex = TargetBlock.ZIndex + 47 + 200

	UICorner_2.CornerRadius = UDim.new(0, 6)
	UICorner_2.Parent = HexCodeFrame

	UIStroke_5.Color = quintus.ThemeColor[quintus.CurrentTheme].Third
	UIStroke_5.Parent = HexCodeFrame
	UIStroke_5.Transparency = (quintus.Stroke and 0) or 1

	HexCodeValue.Name = "HexCodeValue"
	HexCodeValue.Parent = HexCodeFrame
	HexCodeValue.AnchorPoint = Vector2.new(0, 0.5)
	HexCodeValue.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	HexCodeValue.BackgroundTransparency = 1.000
	HexCodeValue.BorderColor3 = Color3.fromRGB(0, 0, 0)
	HexCodeValue.BorderSizePixel = 0
	HexCodeValue.Position = UDim2.new(0, 5, 0.5, 0)
	HexCodeValue.Size = UDim2.new(1, 0, 0.699999988, 0)
	HexCodeValue.ZIndex = TargetBlock.ZIndex + 47 + 200
	HexCodeValue.Font = quintus.CurrentFont.Bd
	HexCodeValue.Text = "#ffff"
	HexCodeValue.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
	HexCodeValue.TextSize = 11.000
	HexCodeValue.TextTransparency = 0.500
	HexCodeValue.TextXAlignment = Enum.TextXAlignment.Left
	
	quintus:AddToRegisiteryFont(HexCodeValue, "Bd")

	BlockRFrame.Name = "BlockRFrame"
	BlockRFrame.Parent = ColorPickerFrame
	BlockRFrame.AnchorPoint = Vector2.new(0, 1)
	BlockRFrame.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Items
	BlockRFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	BlockRFrame.BorderSizePixel = 0
	BlockRFrame.Position = UDim2.new(0, 10, 1, -26)
	BlockRFrame.Size = UDim2.new(0.275000006, 0, 0, 15)
	BlockRFrame.ZIndex = TargetBlock.ZIndex + 47 + 200

	UICorner_3.CornerRadius = UDim.new(0, 6)
	UICorner_3.Parent = BlockRFrame

	UIStroke_6.Color = quintus.ThemeColor[quintus.CurrentTheme].Third
	UIStroke_6.Parent = BlockRFrame
	UIStroke_6.Transparency = (quintus.Stroke and 0) or 1

	CodeRValue.Name = "CodeRValue"
	CodeRValue.Parent = BlockRFrame
	CodeRValue.AnchorPoint = Vector2.new(0, 0.5)
	CodeRValue.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	CodeRValue.BackgroundTransparency = 1.000
	CodeRValue.BorderColor3 = Color3.fromRGB(0, 0, 0)
	CodeRValue.BorderSizePixel = 0
	CodeRValue.Position = UDim2.new(0, 5, 0.5, 0)
	CodeRValue.Size = UDim2.new(1, 0, 0.699999988, 0)
	CodeRValue.ZIndex = TargetBlock.ZIndex + 47 + 200
	CodeRValue.Font = quintus.CurrentFont.Bd
	CodeRValue.Text = "R: 255"
	CodeRValue.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
	CodeRValue.TextSize = 11.000
	CodeRValue.TextTransparency = 0.500
	CodeRValue.TextXAlignment = Enum.TextXAlignment.Left
	
	quintus:AddToRegisiteryFont(CodeRValue, "Bd")

	BlockGFrame.Name = "BlockGFrame"
	BlockGFrame.Parent = ColorPickerFrame
	BlockGFrame.AnchorPoint = Vector2.new(0.5, 1)
	BlockGFrame.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Items
	BlockGFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	BlockGFrame.BorderSizePixel = 0
	BlockGFrame.Position = UDim2.new(0.5, 0, 1, -26)
	BlockGFrame.Size = UDim2.new(0.275000006, 0, 0, 15)
	BlockGFrame.ZIndex = TargetBlock.ZIndex + 47 + 200

	UICorner_4.CornerRadius = UDim.new(0, 6)
	UICorner_4.Parent = BlockGFrame

	UIStroke_7.Color = quintus.ThemeColor[quintus.CurrentTheme].Third
	UIStroke_7.Parent = BlockGFrame
	UIStroke_7.Transparency = (quintus.Stroke and 0) or 1

	CodeGValue.Name = "CodeGValue"
	CodeGValue.Parent = BlockGFrame
	CodeGValue.AnchorPoint = Vector2.new(0, 0.5)
	CodeGValue.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	CodeGValue.BackgroundTransparency = 1.000
	CodeGValue.BorderColor3 = Color3.fromRGB(0, 0, 0)
	CodeGValue.BorderSizePixel = 0
	CodeGValue.Position = UDim2.new(0, 5, 0.5, 0)
	CodeGValue.Size = UDim2.new(1, 0, 0.699999988, 0)
	CodeGValue.ZIndex = TargetBlock.ZIndex + 47 + 200
	CodeGValue.Font = quintus.CurrentFont.Bd
	CodeGValue.Text = "G: 255"
	CodeGValue.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
	CodeGValue.TextSize = 11.000
	CodeGValue.TextTransparency = 0.500
	CodeGValue.TextXAlignment = Enum.TextXAlignment.Left
	
	quintus:AddToRegisiteryFont(CodeGValue, "Bd")

	BlockBFrame.Name = "BlockBFrame"
	BlockBFrame.Parent = ColorPickerFrame
	BlockBFrame.AnchorPoint = Vector2.new(1, 1)
	BlockBFrame.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Items
	BlockBFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	BlockBFrame.BorderSizePixel = 0
	BlockBFrame.Position = UDim2.new(1, -10, 1, -26)
	BlockBFrame.Size = UDim2.new(0.275000006, 0, 0, 15)
	BlockBFrame.ZIndex = TargetBlock.ZIndex + 47 + 200

	UICorner_5.CornerRadius = UDim.new(0, 6)
	UICorner_5.Parent = BlockBFrame

	UIStroke_8.Color = quintus.ThemeColor[quintus.CurrentTheme].Third
	UIStroke_8.Parent = BlockBFrame
	UIStroke_8.Transparency = (quintus.Stroke and 0) or 1

	CodeBValue.Name = "CodeBValue"
	CodeBValue.Parent = BlockBFrame
	CodeBValue.AnchorPoint = Vector2.new(0, 0.5)
	CodeBValue.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	CodeBValue.BackgroundTransparency = 1.000
	CodeBValue.BorderColor3 = Color3.fromRGB(0, 0, 0)
	CodeBValue.BorderSizePixel = 0
	CodeBValue.Position = UDim2.new(0, 5, 0.5, 0)
	CodeBValue.Size = UDim2.new(1, 0, 0.699999988, 0)
	CodeBValue.ZIndex = TargetBlock.ZIndex + 47 + 200
	CodeBValue.Font = quintus.CurrentFont.Bd
	CodeBValue.Text = "B: 255"
	CodeBValue.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
	CodeBValue.TextSize = 11.000
	CodeBValue.TextTransparency = 0.500
	CodeBValue.TextXAlignment = Enum.TextXAlignment.Left
	
	quintus:AddToRegisiteryFont(CodeBValue, "Bd")

	ColorPicker.H = 1
	ColorPicker.S = 1
	ColorPicker.V = 1

	ColorPicker.Thread = quintus:Clean(ColorPickerFrame:GetPropertyChangedSignal("BackgroundTransparency"):Connect(LPH_NO_VIRTUALIZE(function()
		if ColorPickerFrame.BackgroundTransparency > 0.9 then
			ColorPickerFrame.Visible = false
			ColorPickerFrame.Parent = nil
		else
			ColorPickerFrame.Visible = true
			ColorPickerFrame.Parent = quintus.ScreenGui
		end
	end))).Connection

	ColorPicker.SetRender = LPH_NO_VIRTUALIZE(function(Value)
		if Value then
			ColorPickerFrame.Position = UDim2.fromOffset(
				TargetBlock.AbsolutePosition.X + (ColorPickerFrame.AbsoluteSize.X / 2) + 25,
				TargetBlock.AbsolutePosition.Y + 35
			)

			quintus.PlayAnimate(ColorPickerFrame, quintus.ManualTween, {
				BackgroundTransparency = 0,
			})

			quintus.PlayAnimate(SatVibMap, quintus.ManualTween, {
				ImageTransparency = 0,
				BackgroundTransparency = 0,
			})

			quintus.PlayAnimate(CircleIcon, quintus.ManualTween, {
				TextTransparency = 0.500,
			})

			quintus.PlayAnimate(ColorHexMap, quintus.ManualTween, {
				BackgroundTransparency = 0,
			})

			quintus.PlayAnimate(HexCodeFrame, quintus.ManualTween, {
				BackgroundTransparency = 0,
			})

			quintus.PlayAnimate(HexCodeValue, quintus.ManualTween, {
				TextTransparency = 0.500,
			})

			quintus.PlayAnimate(CodeRValue, quintus.ManualTween, {
				TextTransparency = 0.500,
			})

			quintus.PlayAnimate(BlockRFrame, quintus.ManualTween, {
				BackgroundTransparency = 0,
			})

			quintus.PlayAnimate(CodeGValue, quintus.ManualTween, {
				TextTransparency = 0.500,
			})

			quintus.PlayAnimate(BlockGFrame, quintus.ManualTween, {
				BackgroundTransparency = 0,
			})

			quintus.PlayAnimate(CodeBValue, quintus.ManualTween, {
				TextTransparency = 0.500,
			})

			quintus.PlayAnimate(BlockBFrame, quintus.ManualTween, {
				BackgroundTransparency = 0,
			})

			quintus.PlayAnimate(UIStroke, quintus.ManualTween, {
				Transparency = (quintus.Stroke and 0) or 1
			})

			quintus.PlayAnimate(UIStroke_2, quintus.ManualTween, {
				Transparency = (quintus.Stroke and 0) or 1
			})

			quintus.PlayAnimate(UIStroke_3, quintus.ManualTween, {
				Transparency = (quintus.Stroke and 0) or 1
			})

			quintus.PlayAnimate(UIStroke_4, quintus.ManualTween, {
				Transparency = (quintus.Stroke and 0) or 1
			})

			quintus.PlayAnimate(UIStroke_5, quintus.ManualTween, {
				Transparency = (quintus.Stroke and 0) or 1
			})

			quintus.PlayAnimate(UIStroke_6, quintus.ManualTween, {
				Transparency = (quintus.Stroke and 0) or 1
			})

			quintus.PlayAnimate(UIStroke_7, quintus.ManualTween, {
				Transparency = (quintus.Stroke and 0) or 1
			})

			quintus.PlayAnimate(UIStroke_8, quintus.ManualTween, {
				Transparency = (quintus.Stroke and 0) or 1
			})
		else
			quintus.PlayAnimate(ColorPickerFrame, quintus.ManualTween, {
				BackgroundTransparency = 1,
			})

			quintus.PlayAnimate(SatVibMap, quintus.ManualTween, {
				ImageTransparency = 1,
				BackgroundTransparency = 1,
			})

			quintus.PlayAnimate(CircleIcon, quintus.ManualTween, {
				TextTransparency = 1,
			})

			quintus.PlayAnimate(ColorHexMap, quintus.ManualTween, {
				BackgroundTransparency = 1,
			})

			quintus.PlayAnimate(HexCodeFrame, quintus.ManualTween, {
				BackgroundTransparency = 1,
			})

			quintus.PlayAnimate(HexCodeValue, quintus.ManualTween, {
				TextTransparency = 1,
			})

			quintus.PlayAnimate(CodeRValue, quintus.ManualTween, {
				TextTransparency = 1,
			})

			quintus.PlayAnimate(BlockRFrame, quintus.ManualTween, {
				BackgroundTransparency = 1,
			})

			quintus.PlayAnimate(CodeGValue, quintus.ManualTween, {
				TextTransparency = 1,
			})

			quintus.PlayAnimate(BlockGFrame, quintus.ManualTween, {
				BackgroundTransparency = 1,
			})

			quintus.PlayAnimate(CodeBValue, quintus.ManualTween, {
				TextTransparency = 1,
			})

			quintus.PlayAnimate(BlockBFrame, quintus.ManualTween, {
				BackgroundTransparency = 1,
			})

			quintus.PlayAnimate(UIStroke, quintus.ManualTween, {
				Transparency = 1,
			})

			quintus.PlayAnimate(UIStroke_2, quintus.ManualTween, {
				Transparency = 1,
			})

			quintus.PlayAnimate(UIStroke_3, quintus.ManualTween, {
				Transparency = 1,
			})

			quintus.PlayAnimate(UIStroke_4, quintus.ManualTween, {
				Transparency = 1,
			})

			quintus.PlayAnimate(UIStroke_5, quintus.ManualTween, {
				Transparency = 1,
			})

			quintus.PlayAnimate(UIStroke_6, quintus.ManualTween, {
				Transparency = 1,
			})

			quintus.PlayAnimate(UIStroke_7, quintus.ManualTween, {
				Transparency = 1,
			})

			quintus.PlayAnimate(UIStroke_8, quintus.ManualTween, {
				Transparency = 1,
			})
		end
	end)

	function ColorPicker:Update()
		local SubParse = Color3.fromHSV(ColorPicker.H, ColorPicker.S, 1)
		local TargetParse = Color3.fromHSV(ColorPicker.H, 1, 1)
		local MainParse = Color3.fromHSV(ColorPicker.H, ColorPicker.S, ColorPicker.V)

		quintus.PlayAnimate(SatVibMap, quintus.ManualTween, {
			BackgroundColor3 = TargetParse,
		})

		quintus.PlayAnimate(CircleIcon, quintus.ManualTween, {
			Position = UDim2.fromScale(ColorPicker.S, 1 - ColorPicker.V),
		})

		quintus.PlayAnimate(ColorSelection, quintus.ManualTween, {
			Position = UDim2.fromScale(0.5, ColorPicker.H),
		})

		CodeRValue.Text = "R: " .. tostring(math.round(MainParse.R * 255))
		CodeGValue.Text = "G: " .. tostring(math.round(MainParse.G * 255))
		CodeBValue.Text = "B: " .. tostring(math.round(MainParse.B * 255))
		HexCodeValue.Text = "#" .. tostring(MainParse:ToHex())
	end

	ColorPicker.SetRender(false)
	ColorPicker:Update()

	function ColorPicker:SetValue(Value: Color3)
		local H, S, V = Value:ToHSV()

		ColorPicker.H = H
		ColorPicker.S = S
		ColorPicker.V = V

		ColorPicker:Update()
	end

	local SPAWN_THREAD
	local IsHolding = false

	quintus:Clean(ColorPickerFrame.InputBegan:Connect(LPH_NO_VIRTUALIZE(function(Input)
		if
			Input.UserInputType == Enum.UserInputType.MouseButton1
			or Input.UserInputType == Enum.UserInputType.Touch
		then
			IsHolding = true

			if SPAWN_THREAD then
				task.cancel(SPAWN_THREAD)
				SPAWN_THREAD = nil
			end

			SPAWN_THREAD = task.spawn(function()
				while true do
					task.wait(0.00001)
					if not IsHolding then
						break
					end

					if ColorPicker.Callback then
						pcall(ColorPicker.Callback, Color3.fromHSV(ColorPicker.H, ColorPicker.S, ColorPicker.V))
					end
				end
			end)
		end
	end)))

	quintus:Clean(ColorPickerFrame.InputEnded:Connect(LPH_NO_VIRTUALIZE(function(Input)
		if
			Input.UserInputType == Enum.UserInputType.MouseButton1
			or Input.UserInputType == Enum.UserInputType.Touch
		then
			IsHolding = false

			if SPAWN_THREAD then
				task.cancel(SPAWN_THREAD)
				SPAWN_THREAD = nil
			end
		end
	end)))

	quintus:Clean(ColorHexMap.InputBegan:Connect(LPH_NO_VIRTUALIZE(function(Input)
		if
			Input.UserInputType == Enum.UserInputType.MouseButton1
			or Input.UserInputType == Enum.UserInputType.Touch
		then
			IsHolding = true

			while UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) or IsHolding do
				task.wait()
				local ColorY = ColorHexMap.AbsolutePosition.Y
				local ColorYM = ColorY + ColorHexMap.AbsoluteSize.Y
				local Value = math.clamp(Mouse.Y, ColorY, ColorYM)
				local Code = ((Value - ColorY) / (ColorYM - ColorY))

				ColorPicker.H = Code

				ColorPicker:Update()
			end
		end
	end)))

	quintus:Clean(SatVibMap.InputBegan:Connect(LPH_NO_VIRTUALIZE(function(Input)
		if
			Input.UserInputType == Enum.UserInputType.MouseButton1
			or Input.UserInputType == Enum.UserInputType.Touch
		then
			IsHolding = true

			while UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) or IsHolding do
				task.wait()
				local PosX = SatVibMap.AbsolutePosition.X
				local ScaleX = PosX + SatVibMap.AbsoluteSize.X
				local Value, PosY = math.clamp(Mouse.X, PosX, ScaleX), SatVibMap.AbsolutePosition.Y
				local ScaleY = PosY + SatVibMap.AbsoluteSize.Y
				local Vals = math.clamp(Mouse.Y, PosY, ScaleY)

				ColorPicker.S = (Value - PosX) / (ScaleX - PosX)
				ColorPicker.V = (1 - ((Vals - PosY) / (ScaleY - PosY)))

				ColorPicker:Update()
			end
		end
	end)))

	local SingalCloser
	quintus:CreateInput(
		TargetBlock,
		LPH_NO_VIRTUALIZE(function()
			if SingalCloser then
				SingalCloser:Disconnect()
				SingalCloser = nil
			end

			ColorPicker.SetRender(true)

			SingalCloser = quintus:Clean(UserInputService.InputBegan:Connect(function(Input)
				if
					Input.UserInputType == Enum.UserInputType.MouseButton1
					or Input.UserInputType == Enum.UserInputType.Touch
				then
					if
						not quintus:IsMouseOverFrame(TargetBlock)
						and not quintus:IsMouseOverFrame(ColorPickerFrame)
					then
						ColorPicker.SetRender(false)

						if SingalCloser then
							SingalCloser:Disconnect()
							SingalCloser = nil
						end
					end
				end
			end)).Connection
		end)
	)

	return ColorPicker
end

function quintus:RegisiterItems(Block: Frame, Signal)
	local Items = {}

	function Items:AddToggle(Flag: string, Config)
		Config = quintus:ProcessParams(Config, {
			Title = "Toggle",
			Default = false,
			Callback = EmptyFunction,
			Option = false,
		})

		local Toggle = {}

		local ToggleFrame = Instance.new("Frame")
		local ToggleIner = Instance.new("Frame")
		local UIStroke = Instance.new("UIStroke")
		local UICorner = Instance.new("UICorner")
		local EnableIcon = Instance.new("TextLabel")
		local Frame = Instance.new("Frame")
		local UICorner_2 = Instance.new("UICorner")
		--local UIGradient = Instance.new("UIGradient")
		local MainLabel = Instance.new("TextLabel")
		local LabelIcon = Instance.new("TextLabel")

		ToggleFrame.Name = "ToggleFrame"
		ToggleFrame.Parent = Block
		ToggleFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ToggleFrame.BackgroundTransparency = 1.000
		ToggleFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ToggleFrame.BorderSizePixel = 0
		ToggleFrame.Size = UDim2.new(1, -5, 0, 15)
		ToggleFrame.ZIndex = Block.ZIndex + 10

		ToggleIner.Name = "ToggleIner"
		ToggleIner.Parent = ToggleFrame
		ToggleIner.AnchorPoint = Vector2.new(0, 0.5)
		ToggleIner.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Items
		ToggleIner.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ToggleIner.BorderSizePixel = 0
		ToggleIner.Position = UDim2.new(0, 3, 0.5, 0)
		ToggleIner.Size = UDim2.new(1, 0, 1, 0)
		ToggleIner.SizeConstraint = Enum.SizeConstraint.RelativeYY
		ToggleIner.ZIndex = Block.ZIndex + 10

		UIStroke.Color = quintus.ThemeColor[quintus.CurrentTheme].Third
		UIStroke.Parent = ToggleIner
		UIStroke.Transparency = (quintus.Stroke and 0) or 1

		UICorner.CornerRadius = UDim.new(0, 4)
		UICorner.Parent = ToggleIner

		EnableIcon.Name = "EnableIcon"
		EnableIcon.Parent = ToggleIner
		EnableIcon.AnchorPoint = Vector2.new(0.5, 0.5)
		EnableIcon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		EnableIcon.BackgroundTransparency = 1.000
		EnableIcon.BorderColor3 = Color3.fromRGB(0, 0, 0)
		EnableIcon.BorderSizePixel = 0
		EnableIcon.Position = UDim2.new(0.5, 0, 0.5, 0)
		EnableIcon.Size = UDim2.new(0.800000012, 0, 0.800000012, 0)
		EnableIcon.ZIndex = Block.ZIndex + 12
		EnableIcon.FontFace = quintus.BuiltInBold
		EnableIcon.Text = "check-large"
		EnableIcon.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Main
		EnableIcon.TextScaled = true
		EnableIcon.TextSize = 14.000
		EnableIcon.TextTransparency = 0.200
		EnableIcon.TextWrapped = true
		EnableIcon.Visible = false

		Frame.Parent = ToggleIner
		Frame.AnchorPoint = Vector2.new(0.5, 0.5)
		Frame.BackgroundColor3 = quintus.AccentColor
		Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Frame.BorderSizePixel = 0
		Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
		Frame.Size = UDim2.new(1, 0, 1, 0)
		Frame.ZIndex = Block.ZIndex + 11

		quintus:AddToRegisiteryColor(Frame, "BackgroundColor3")

		UICorner_2.CornerRadius = UDim.new(0, 4)
		UICorner_2.Parent = Frame

		--[[UIGradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, quintus.ThemeColor[quintus.CurrentTheme].Text),
			ColorSequenceKeypoint.new(1.00, Color3.fromRGB(153, 153, 153)),
		})
		UIGradient.Rotation = 90
		UIGradient.Parent = Frame]]

		MainLabel.Name = "MainLabel"
		MainLabel.Parent = ToggleFrame
		MainLabel.AnchorPoint = Vector2.new(0, 0.5)
		MainLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		MainLabel.BackgroundTransparency = 1.000
		MainLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		MainLabel.BorderSizePixel = 0
		MainLabel.Position = UDim2.new(0, 25, 0.5, 0)
		MainLabel.Size = UDim2.new(0, 200, 1, 0)
		MainLabel.ZIndex = Block.ZIndex + 10
		MainLabel.Font = quintus.CurrentFont.Bd
		MainLabel.Text = Config.Title
		MainLabel.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
		MainLabel.TextSize = 12.000
		MainLabel.TextTransparency = 0.250
		MainLabel.TextXAlignment = Enum.TextXAlignment.Left
	
		quintus:AddToRegisiteryFont(MainLabel, "Bd")

		LabelIcon.Name = "LabelIcon"
		LabelIcon.Parent = ToggleFrame
		LabelIcon.AnchorPoint = Vector2.new(1, 0.5)
		LabelIcon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		LabelIcon.BackgroundTransparency = 1.000
		LabelIcon.BorderColor3 = Color3.fromRGB(0, 0, 0)
		LabelIcon.BorderSizePixel = 0
		LabelIcon.Position = UDim2.new(1, -6, 0.5, 0)
		LabelIcon.Size = UDim2.new(0.949999988, 0, 0.949999988, 0)
		LabelIcon.SizeConstraint = Enum.SizeConstraint.RelativeYY
		LabelIcon.ZIndex = Block.ZIndex + 12
		LabelIcon.FontFace = quintus.BuiltInBold
		LabelIcon.Text = "gear"
		LabelIcon.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
		LabelIcon.TextScaled = true
		LabelIcon.TextSize = 14.000
		LabelIcon.TextTransparency = 0.500
		LabelIcon.TextWrapped = true
		LabelIcon.Visible = Config.Option

		function Toggle:SetToggle(value)
			if value then
				quintus.PlayAnimate(MainLabel, quintus.ManualTween, {
					TextTransparency = 0.25,
				})

				quintus.PlayAnimate(EnableIcon, quintus.ManualTween, {
					TextTransparency = 0.2,
					Size = UDim2.new(0.8, 0, 0.8, 0),
				})

				quintus.PlayAnimate(Frame, quintus.ManualTween, {
					BackgroundTransparency = 0,
					Size = UDim2.new(1, 0, 1, 0)
				})
			else
				quintus.PlayAnimate(MainLabel, quintus.ManualTween, {
					TextTransparency = 0.45,
				})

				quintus.PlayAnimate(EnableIcon, quintus.ManualTween, {
					TextTransparency = 1,
					Size = UDim2.new(0.5, 0, 0.5, 0),
				})

				quintus.PlayAnimate(Frame, quintus.ManualTween, {
					BackgroundTransparency = 1,
					Size = UDim2.new(0, 0, 0, 0)
				})
			end
		end

		Toggle.SetRender = LPH_NO_VIRTUALIZE(function(value)
			if value then
				Toggle:SetToggle(Config.Default)

				quintus.PlayAnimate(LabelIcon, quintus.ManualTween, {
					TextTransparency = 0.5,
				})

				quintus.PlayAnimate(UIStroke, quintus.ManualTween, {
					Transparency = (quintus.Stroke and 0) or 1
				})

				quintus.PlayAnimate(ToggleIner, quintus.ManualTween, {
					BackgroundTransparency = 0,
				})
			else
				quintus.PlayAnimate(LabelIcon, quintus.ManualTween, {
					TextTransparency = 1,
				})

				quintus.PlayAnimate(UIStroke, quintus.ManualTween, {
					Transparency = 1,
				})

				quintus.PlayAnimate(ToggleIner, quintus.ManualTween, {
					BackgroundTransparency = 1,
				})

				quintus.PlayAnimate(MainLabel, quintus.ManualTween, {
					TextTransparency = 1,
				})

				quintus.PlayAnimate(EnableIcon, quintus.ManualTween, {
					TextTransparency = 1,
					Size = UDim2.new(0.5, 0, 0.5, 0),
				})

				quintus.PlayAnimate(Frame, quintus.ManualTween, {
					BackgroundTransparency = 1,
				})
			end
		end)

		quintus:CreateInput(
			ToggleIner,
			LPH_NO_VIRTUALIZE(function()
				Config.Default = not Config.Default

				Toggle:SetToggle(Config.Default)

				OnCallbackEvent:Fire()

				Config.Callback(Config.Default, Toggle)
			end)
		)

		Toggle:SetToggle(Config.Default)
		Toggle.SetRender(Signal:GetValue())
		Signal:Connect(Toggle.SetRender)

		function Toggle:SetValue(v)
			Config.Default = v

			Toggle:SetToggle(v)

			OnCallbackEvent:Fire()

			Config.Callback(Config.Default, Toggle)
		end

		if Config.Option then
			Toggle.Option = quintus:CreateOption(LabelIcon).Option
		end

		function Toggle:GetValue()
			return Config.Default
		end

		function Toggle:SetVisible(bool)
			ToggleFrame.Visible = bool
		end

		Toggle.Topic = MainLabel.Text
		function Toggle:ChangeTopic(Text)
			MainLabel.Text = Text
		end

		if Flag then
			quintus.Flags[Flag] = Toggle
		end

		return Toggle
	end

	function Items:AddSlider(Flag: string, Config)
		Config = quintus:ProcessParams(Config, {
			Title = "Slider",
			Default = 50,
			Min = 0,
			Max = 100,
			Rounding = 0,
			Type = "",
			Nums = {},
			Option = false,
			Callback = EmptyFunction,
		})

		local GetModalSize = LPH_NO_VIRTUALIZE(function()
			return (Config.Default - Config.Min) / (Config.Max - Config.Min)
		end)

		local Slider = {}
		local SliderFrame = Instance.new("Frame")
		local MainLabel = Instance.new("TextLabel")
		local LabelIcon = Instance.new("TextLabel")
		local SlideBox = Instance.new("Frame")
		local UICorner = Instance.new("UICorner")
		local UIStroke = Instance.new("UIStroke")
		local MovingFrame = Instance.new("Frame")
		local UICorner_2 = Instance.new("UICorner")
		--local UIGradient = Instance.new("UIGradient")
		local InputBox = Instance.new("Frame")
		local UIStroke_2 = Instance.new("UIStroke")
		local UICorner_3 = Instance.new("UICorner")
		local ValueLabel = Instance.new("TextBox")
		local UIStroke_3 = Instance.new("UIStroke")
		local UICorner_4 = Instance.new("UICorner")

		SliderFrame.Name = "SliderFrame"
		SliderFrame.Parent = Block
		SliderFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		SliderFrame.BackgroundTransparency = 1.000
		SliderFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		SliderFrame.BorderSizePixel = 0
		SliderFrame.Size = UDim2.new(1, -5, 0, 33)
		SliderFrame.ZIndex = Block.ZIndex + 10

		MainLabel.Name = "MainLabel"
		MainLabel.Parent = SliderFrame
		MainLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		MainLabel.BackgroundTransparency = 1.000
		MainLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		MainLabel.BorderSizePixel = 0
		MainLabel.Position = UDim2.new(0, 3, 0, 5)
		MainLabel.Size = UDim2.new(0, 60, 0, 10)
		MainLabel.ZIndex = Block.ZIndex + 10
		MainLabel.Font = quintus.CurrentFont.Bd
		MainLabel.Text = Config.Title
		MainLabel.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
		MainLabel.TextSize = 12.000
		MainLabel.TextTransparency = 0.250
		MainLabel.TextXAlignment = Enum.TextXAlignment.Left
	
		quintus:AddToRegisiteryFont(MainLabel, "Bd")

		LabelIcon.Name = "LabelIcon"
		LabelIcon.Parent = SliderFrame
		LabelIcon.AnchorPoint = Vector2.new(1, 0)
		LabelIcon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		LabelIcon.BackgroundTransparency = 1.000
		LabelIcon.BorderColor3 = Color3.fromRGB(0, 0, 0)
		LabelIcon.BorderSizePixel = 0
		LabelIcon.Position = UDim2.new(1, -6, 0, 3)
		LabelIcon.Size = UDim2.new(0, 14, 0, 14)
		LabelIcon.SizeConstraint = Enum.SizeConstraint.RelativeYY
		LabelIcon.ZIndex = Block.ZIndex + 12
		LabelIcon.FontFace = quintus.BuiltInBold
		LabelIcon.Text = "gear"
		LabelIcon.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
		LabelIcon.TextScaled = true
		LabelIcon.TextSize = 14.000
		LabelIcon.TextTransparency = 0.500
		LabelIcon.TextWrapped = true
		LabelIcon.Visible = Config.Option or false

		SlideBox.Name = "SlideBox"
		SlideBox.Parent = SliderFrame
		SlideBox.AnchorPoint = Vector2.new(0.5, 1)
		SlideBox.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Items
		SlideBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
		SlideBox.BorderSizePixel = 0
		SlideBox.Position = UDim2.new(0.5, 0, 1, -1)
		SlideBox.Size = UDim2.new(1, -17, 0, 6)
		SlideBox.ZIndex = Block.ZIndex + 12

		UICorner.CornerRadius = UDim.new(0, 6)
		UICorner.Parent = SlideBox

		UIStroke.Color = quintus.ThemeColor[quintus.CurrentTheme].Third
		UIStroke.Parent = SlideBox
		UIStroke.Transparency = (quintus.Stroke and 0) or 1

		MovingFrame.Name = "MovingFrame"
		MovingFrame.Parent = SlideBox
		MovingFrame.AnchorPoint = Vector2.new(0, 0.5)
		MovingFrame.BackgroundColor3 = quintus.AccentColor
		MovingFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		MovingFrame.BorderSizePixel = 0
		MovingFrame.Position = UDim2.new(0, 0, 0.5, 0)
		MovingFrame.Size = UDim2.new(GetModalSize(), 0, 1, 0)

		quintus:AddToRegisiteryColor(MovingFrame, "BackgroundColor3")

		MovingFrame.ZIndex = Block.ZIndex + 13

		UICorner_2.CornerRadius = UDim.new(0, 6)
		UICorner_2.Parent = MovingFrame

		--[[UIGradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.00, quintus.ThemeColor[quintus.CurrentTheme].Text),
			ColorSequenceKeypoint.new(1.00, Color3.fromRGB(153, 153, 153)),
		})
		UIGradient.Rotation = 90
		UIGradient.Parent = MovingFrame]]

		InputBox.Name = "InputBox"
		InputBox.Parent = MovingFrame
		InputBox.AnchorPoint = Vector2.new(1, 0.5)
		InputBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		InputBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
		InputBox.BorderSizePixel = 0
		InputBox.Position = UDim2.new(1, 5, 0.5, 0)
		InputBox.Size = UDim2.new(0, 8, 0, 12)
		InputBox.ZIndex = Block.ZIndex + 13
		InputBox.ClipsDescendants = true

		UIStroke_2.Color = quintus.ThemeColor[quintus.CurrentTheme].Third
		UIStroke_2.Parent = InputBox
		UIStroke_2.Transparency = (quintus.Stroke and 0) or 1

		UICorner_3.CornerRadius = UDim.new(0, 3)
		UICorner_3.Parent = InputBox

		ValueLabel.Name = "ValueLabel"
		ValueLabel.Parent = SliderFrame
		ValueLabel.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Items
		ValueLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ValueLabel.BorderSizePixel = 0
		ValueLabel.Position = UDim2.new(0, 65, 0, 5)
		ValueLabel.Size = UDim2.new(0, 25, 0, 10)
		ValueLabel.ZIndex = Block.ZIndex + 10
		ValueLabel.Font = quintus.CurrentFont.Bd
		ValueLabel.Text = (tostring(Config.Default) or "").. (Config.Type and typeof(Config.Type) == "function" and tostring(Config.Type(Config.Default or 0)) or tostring(Config.Type) or "")
		ValueLabel.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
		ValueLabel.TextSize = 11.000
		ValueLabel.TextTransparency = 0.500
		ValueLabel.ClearTextOnFocus = false
	
		quintus:AddToRegisiteryFont(ValueLabel, "Bd")

		UIStroke_3.Color = quintus.ThemeColor[quintus.CurrentTheme].Third
		UIStroke_3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		UIStroke_3.Parent = ValueLabel
		UIStroke_3.Transparency = (quintus.Stroke and 0) or 1

		UICorner_4.CornerRadius = UDim.new(0, 3)
		UICorner_4.Parent = ValueLabel

		Slider.SetRender = LPH_NO_VIRTUALIZE(function(v1)
			if v1 then
				quintus.PlayAnimate(MainLabel, quintus.ManualTween, {
					TextTransparency = 0.250,
				})

				quintus.PlayAnimate(SlideBox, quintus.ManualTween, {
					BackgroundTransparency = 0,
				})

				quintus.PlayAnimate(MovingFrame, quintus.ManualTween, {
					BackgroundTransparency = 0,
					Size = UDim2.new(GetModalSize(), 0, 1, 0),
				})

				quintus.PlayAnimate(InputBox, quintus.ManualTween, {
					BackgroundTransparency = 0,
				})

				quintus.PlayAnimate(ValueLabel, quintus.ManualTween, {
					TextTransparency = 0.500,
					BackgroundTransparency = 0,
				})

				quintus.PlayAnimate(UIStroke, quintus.ManualTween, {
					Transparency = (quintus.Stroke and 0) or 1
				})

				quintus.PlayAnimate(UIStroke_2, quintus.ManualTween, {
					Transparency = (quintus.Stroke and 0) or 1
				})

				quintus.PlayAnimate(UIStroke_3, quintus.ManualTween, {
					Transparency = (quintus.Stroke and 0) or 1
				})

				quintus.PlayAnimate(LabelIcon, quintus.ManualTween, {
					TextTransparency = 0.500,
				})
			else
				quintus.PlayAnimate(LabelIcon, quintus.ManualTween, {
					TextTransparency = 1,
				})

				quintus.PlayAnimate(MainLabel, quintus.ManualTween, {
					TextTransparency = 1,
				})

				quintus.PlayAnimate(SlideBox, quintus.ManualTween, {
					BackgroundTransparency = 1,
				})

				quintus.PlayAnimate(MovingFrame, quintus.ManualTween, {
					BackgroundTransparency = 1,
					Size = UDim2.new(GetModalSize(), 0, 1, 0),
				})

				quintus.PlayAnimate(InputBox, quintus.ManualTween, {
					BackgroundTransparency = 1,
				})

				quintus.PlayAnimate(ValueLabel, quintus.ManualTween, {
					TextTransparency = 1,
					BackgroundTransparency = 1,
				})

				quintus.PlayAnimate(UIStroke, quintus.ManualTween, {
					Transparency = 1,
				})

				quintus.PlayAnimate(UIStroke_2, quintus.ManualTween, {
					Transparency = 1,
				})

				quintus.PlayAnimate(UIStroke_3, quintus.ManualTween, {
					Transparency = 1,
				})
			end
		end)

		task.spawn(function()
			repeat
				task.wait(0.1)
				local MainSize = TextService:GetTextSize(
					MainLabel.Text,
					MainLabel.TextSize,
					MainLabel.Font,
					Vector2.new(math.huge, math.huge)
				)
				local ValueSize = TextService:GetTextSize(
					ValueLabel.Text,
					ValueLabel.TextSize,
					ValueLabel.Font,
					Vector2.new(math.huge, math.huge)
				)

				ValueLabel.Size = UDim2.new(0, ValueSize.X + 10, 0, 10)
				ValueLabel.Position = UDim2.new(0, MainSize.X + 10, 0, 5)
			until quintus == nil or quintus.Stopped
		end)

		--[[local UpdateText = LPH_NO_VIRTUALIZE(function()
			
		end)

		UpdateText()]]

		local LoadText = LPH_NO_VIRTUALIZE(function()
			if Config.Nums[Config.Default] then
				ValueLabel.Text = Config.Nums[Config.Default]
			else
				ValueLabel.Text = tostring(Config.Default) .. (Config.Type and typeof(Config.Type) == "function" and tostring(Config.Type(Config.Default or 0)) or tostring(Config.Type) or "")
			end

			if Signal:GetValue() then
				quintus.PlayAnimate(MovingFrame, quintus.ManualTween, {
					Size = UDim2.new(GetModalSize(), 0, 1, 0),
				})
			end

			--UpdateText()
		end)

		quintus:Clean(ValueLabel.Focused:Connect(LPH_NO_VIRTUALIZE(function()
			ValueLabel.Text = tostring(Config.Default or ValueLabel.Text)
		end)))
		quintus:Clean(ValueLabel.FocusLost:Connect(LPH_NO_VIRTUALIZE(function()
			local OutVal = quintus:ParseNumber(ValueLabel.Text, true)
			if OutVal then
				local Value = quintus.Rounding(OutVal, Config.Rounding)

				if Value then
					Config.Default = Value

					LoadText()

					Config.Callback(Config.Default)
				else
					LoadText()
				end
			else
				LoadText()
			end
		end)))

		local IsHold = false

		local Update = LPH_NO_VIRTUALIZE(function(Input)
			local SizeScale =
				math.clamp(((Input.Position.X - SlideBox.AbsolutePosition.X) / SlideBox.AbsoluteSize.X), 0, 1)
			local Main = ((Config.Max - Config.Min) * SizeScale) + Config.Min
			local Value = quintus.Rounding(Main, Config.Rounding)
			local PositionX = UDim2.fromScale(SizeScale, 1)
			local Size = (Value - Config.Min) / (Config.Max - Config.Min)

			quintus.PlayAnimate(MovingFrame, quintus.ManualTween, {
				Size = UDim2.new(Size, 0, 1, 0),
			})

			Config.Default = Value

			if Config.Nums[Config.Default] then
				ValueLabel.Text = tostring(Config.Nums[Config.Default])
			else
				ValueLabel.Text = tostring(Config.Default) .. (Config.Type and typeof(Config.Type) == "function" and tostring(Config.Type(Config.Default or 0)) or tostring(Config.Type) or "")
			end

			--UpdateText()

			Config.Callback(Value, Slider)
		end)

		do
			quintus:Clean(SlideBox.InputBegan:Connect(LPH_NO_VIRTUALIZE(function(Input)
				if
					Input.UserInputType == Enum.UserInputType.MouseButton1
					or Input.UserInputType == Enum.UserInputType.Touch
				then
					IsHold = true
					Update(Input)
				end
			end)))

			quintus:Clean(SlideBox.InputEnded:Connect(LPH_NO_VIRTUALIZE(function(Input)
				if
					Input.UserInputType == Enum.UserInputType.MouseButton1
					or Input.UserInputType == Enum.UserInputType.Touch
				then
					if UserInputService.TouchEnabled then
						if not quintus:IsMouseOverFrame(SlideBox) then
							IsHold = false
						end
					else
						IsHold = false
					end
				end
			end)))

			quintus:Clean(UserInputService.InputChanged:Connect(function(Input)
				if IsHold then
					if
						Input.UserInputType == Enum.UserInputType.MouseMovement
						or Input.UserInputType == Enum.UserInputType.Touch
					then
						if UserInputService.TouchEnabled then
							if not quintus:IsMouseOverFrame(SlideBox) then
								IsHold = false
							else
								Update(Input)
							end
						else
							Update(Input)
						end
					end
				end
			end))
		end

		Slider.SetRender(Signal:GetValue())
		Signal:Connect(Slider.SetRender)

		function Slider:SetValue(v)
			Config.Default = v

			if Signal:GetValue() then
				MovingFrame.Size = UDim2.new(GetModalSize(), 0, 1, 0)
			end

			if Config.Nums[Config.Default] then
				ValueLabel.Text = tostring(Config.Nums[Config.Default])
			else
				ValueLabel.Text = tostring(Config.Default) .. tostring((Config.Type and typeof(Config.Type) == "function" and (Config.Type(Config.Default or 0) or "") or tostring(Config.Type) or "")) or ""
			end

			--UpdateText()

			Config.Callback(Config.Default, Slider)
		end

		if Config.Option then
			Slider.Option = quintus:CreateOption(LabelIcon).Option
		end

		function Slider:GetValue()
			return Config.Default
		end

		function Slider:SetVisible(bool)
			SliderFrame.Visible = bool
		end

		Slider.Topic = MainLabel.Text
		function Slider:ChangeTopic(Text)
			MainLabel.Text = Text
		end

		if Flag then
			quintus.Flags[Flag] = Slider
		end

		return Slider
	end

	function Items:AddLabel(Text: string, Center: any)
		local isCenter = Center or false
		local LabelFrame = Instance.new("Frame")
		local MainLabel = Instance.new("TextButton") --Instance.new("TextLabel")

		LabelFrame.Name = "LabelFrame"
		LabelFrame.Parent = Block
		LabelFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		LabelFrame.BackgroundTransparency = 1.000
		LabelFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		LabelFrame.BorderSizePixel = 0
		LabelFrame.Size = UDim2.new(1, -5, 0, 20)
		LabelFrame.ZIndex = Block.ZIndex + 10

		MainLabel.Name = "MainLabel"
		MainLabel.Parent = LabelFrame
		MainLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		MainLabel.BackgroundTransparency = 1.000
		MainLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		MainLabel.BorderSizePixel = 0
		if isCenter then
			MainLabel.AnchorPoint = Vector2.new(0.5, 0)
			MainLabel.TextXAlignment = Enum.TextXAlignment.Center
			MainLabel.Position = UDim2.new(0.5, 0, 0, 2)
		else
			MainLabel.TextXAlignment = Enum.TextXAlignment.Left
			MainLabel.Position = UDim2.new(0, 3, 0, 2)
		end
		MainLabel.Size = UDim2.new(1, 0, 1, 0)
		MainLabel.ZIndex = Block.ZIndex + 10
		MainLabel.Font = quintus.CurrentFont.Bd
		MainLabel.RichText = true
		MainLabel.Text = Text
		MainLabel.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
		MainLabel.TextSize = 11.000
		MainLabel.TextTransparency = 0.250
		MainLabel.TextYAlignment = Enum.TextYAlignment.Top
		MainLabel.TextWrapped = true
	
		quintus:AddToRegisiteryFont(MainLabel, "Bd")

		local Label = {}

		Label.SetRender = LPH_NO_VIRTUALIZE(function(value)
			if value then
				quintus.PlayAnimate(MainLabel, quintus.ManualTween, {
					TextTransparency = 0.250,
				})
			else
				quintus.PlayAnimate(MainLabel, quintus.ManualTween, {
					TextTransparency = 1,
				})
			end
		end)

		Label.SetRender(Signal:GetValue())
		Signal:Connect(Label.SetRender)
	
		task.spawn(function()
			repeat
				task.wait(0.1)
				local Text = TextService:GetTextSize(
					MainLabel.ContentText,
					MainLabel.TextSize,
					MainLabel.Font,
					Vector2.new(LabelFrame.AbsoluteSize.X + 5, math.huge)
				)

				LabelFrame.Size = UDim2.new(1, -5, 0, Text.Y + 5)
			until quintus == nil or quintus.Stopped
		end)

		function Label:SetText(text)
			MainLabel.Text = text
		end

		function Label:SetVisible(bool)
			LabelFrame.Visible = bool
		end

		Label.Interact = MainLabel

		return Label
	end

	function Items:AddImage(thisIsImage: string, Sizes: any)
		local AspectSize = (Sizes and (-Sizes)) or -5
		local ImageFrame = Instance.new("Frame")
		local MainImage = Instance.new("ImageLabel")
		local AspectRatio = Instance.new("UIAspectRatioConstraint")
		local UICorner = Instance.new("UICorner")

		ImageFrame.Name = "ImageFrame"
		ImageFrame.Parent = Block
		ImageFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ImageFrame.BackgroundTransparency = 1.000
		ImageFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ImageFrame.BorderSizePixel = 0
		ImageFrame.Size = UDim2.new(1, AspectSize, 0, 140)
		ImageFrame.ZIndex = Block.ZIndex + 10

		AspectRatio.Name = "AspectRatio"
		AspectRatio.Parent = ImageFrame
		AspectRatio.AspectRatio = 1
		AspectRatio.AspectType = Enum.AspectType.FitWithinMaxSize
		AspectRatio.DominantAxis = Enum.DominantAxis.Width

		MainImage.AnchorPoint = Vector2.new(0.5, 0)
		MainImage.Name = "MainImage"
		MainImage.Parent = ImageFrame
		MainImage.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		MainImage.BackgroundTransparency = 1.000
		MainImage.BorderColor3 = Color3.fromRGB(0, 0, 0)
		MainImage.BorderSizePixel = 0
		MainImage.Position = UDim2.new(0.5, 0, 0, 2)
		MainImage.Size = UDim2.new(1, 0, 1, 0)
		MainImage.ZIndex = Block.ZIndex + 10
		MainImage.ImageTransparency = 0
		MainImage.Image = thisIsImage

		UICorner.Parent = MainImage

		local Image = {}

		Image.SetRender = LPH_NO_VIRTUALIZE(function(value)
			if value then
				quintus.PlayAnimate(MainImage, quintus.ManualTween, {
					ImageTransparency = 0,
				})
			else
				quintus.PlayAnimate(MainImage, quintus.ManualTween, {
					ImageTransparency = 1,
				})
			end
		end)

		Image.SetRender(Signal:GetValue())
		Signal:Connect(Image.SetRender)

		function Image:SetImage(thisIsImage)
			MainImage.Image = thisIsImage
		end

		function Image:SetVisible(bool)
			ImageFrame.Visible = bool
		end

		return Image
	end

	function Items:AddKeybind(Flag: string, Config)
		Config = quintus:ProcessParams(Config, {
			Title = "Keybind",
			Default = nil,
			Callback = EmptyFunction,
			Blacklist = {},
		})

		local Keybind = {}

		Keybind.Parse = LPH_NO_VIRTUALIZE(function(value)
			if not value then
				return "None"
			end

			return (typeof(value) == "EnumItem" and value.Name) or tostring(value)
		end)

		local KeybindFrame = Instance.new("Frame")
		local MainLabel = Instance.new("TextLabel")
		local BindableBox = Instance.new("Frame")
		local UICorner = Instance.new("UICorner")
		local UIStroke = Instance.new("UIStroke")
		local ValueLabel = Instance.new("TextLabel")

		KeybindFrame.Name = "KeybindFrame"
		KeybindFrame.Parent = Block
		KeybindFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		KeybindFrame.BackgroundTransparency = 1.000
		KeybindFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		KeybindFrame.BorderSizePixel = 0
		KeybindFrame.Size = UDim2.new(1, -5, 0, 20)
		KeybindFrame.ZIndex = Block.ZIndex + 10

		MainLabel.Name = "MainLabel"
		MainLabel.Parent = KeybindFrame
		MainLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		MainLabel.BackgroundTransparency = 1.000
		MainLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		MainLabel.BorderSizePixel = 0
		MainLabel.Position = UDim2.new(0, 3, 0, 5)
		MainLabel.Size = UDim2.new(0, 70, 0, 10)
		MainLabel.ZIndex = Block.ZIndex + 10
		MainLabel.Font = quintus.CurrentFont.Bd
		MainLabel.Text = Config.Title
		MainLabel.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
		MainLabel.TextSize = 12.000
		MainLabel.TextTransparency = 0.5
		MainLabel.TextXAlignment = Enum.TextXAlignment.Left
	
		quintus:AddToRegisiteryFont(MainLabel, "Bd")

		BindableBox.Name = "BindableBox"
		BindableBox.Parent = KeybindFrame
		BindableBox.AnchorPoint = Vector2.new(1, 0)
		BindableBox.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Items
		BindableBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
		BindableBox.BorderSizePixel = 0
		BindableBox.Position = UDim2.new(1, -3, 0, 3)
		BindableBox.Size = UDim2.new(0, 75, 0, 15)
		BindableBox.ZIndex = Block.ZIndex + 12

		UICorner.CornerRadius = UDim.new(0, 4)
		UICorner.Parent = BindableBox

		UIStroke.Color = quintus.ThemeColor[quintus.CurrentTheme].Third
		UIStroke.Parent = BindableBox
		UIStroke.Transparency = (quintus.Stroke and 0) or 1

		ValueLabel.Name = "ValueLabel"
		ValueLabel.Parent = BindableBox
		ValueLabel.AnchorPoint = Vector2.new(0.5, 0.5)
		ValueLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ValueLabel.BackgroundTransparency = 1.000
		ValueLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ValueLabel.BorderSizePixel = 0
		ValueLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
		ValueLabel.Size = UDim2.new(1, 0, 0.699999988, 0)
		ValueLabel.ZIndex = Block.ZIndex + 13
		ValueLabel.Font = quintus.CurrentFont.Bd
		ValueLabel.Text = "Key: " .. Keybind.Parse(Config.Default)
		ValueLabel.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
		ValueLabel.TextSize = 11.000
		ValueLabel.TextTransparency = 0.500
	
		quintus:AddToRegisiteryFont(ValueLabel, "Bd")

		Keybind.SetRender = LPH_NO_VIRTUALIZE(function(value)
			if value then
				quintus.PlayAnimate(MainLabel, quintus.ManualTween, {
					TextTransparency = 0.5,
				})

				quintus.PlayAnimate(BindableBox, quintus.ManualTween, {
					BackgroundTransparency = 0,
				})

				quintus.PlayAnimate(UIStroke, quintus.ManualTween, {
					Transparency = (quintus.Stroke and 0) or 1
				})

				quintus.PlayAnimate(ValueLabel, quintus.ManualTween, {
					TextTransparency = 0.500,
				})
			else
				quintus.PlayAnimate(MainLabel, quintus.ManualTween, {
					TextTransparency = 1,
				})

				quintus.PlayAnimate(BindableBox, quintus.ManualTween, {
					BackgroundTransparency = 1,
				})

				quintus.PlayAnimate(UIStroke, quintus.ManualTween, {
					Transparency = 1,
				})

				quintus.PlayAnimate(ValueLabel, quintus.ManualTween, {
					TextTransparency = 1,
				})
			end
		end)

		local Update = LPH_NO_VIRTUALIZE(function()
			local size = TextService:GetTextSize(
				ValueLabel.Text,
				ValueLabel.TextSize,
				ValueLabel.Font,
				Vector2.new(math.huge, math.huge)
			)

			quintus.PlayAnimate(BindableBox, quintus.ManualTween, {
				Size = UDim2.new(0, size.X + 15, 0, 15),
			})
		end)

		Update()

		local IsBlacklist = LPH_NO_VIRTUALIZE(function(v)
			return Config.Blacklist and (Config.Blacklist[v] or table.find(Config.Blacklist, v))
		end)

		local IsBinding = false
		local binda = quintus:CreateInput(BindableBox, function()
			if IsBinding then
				return
			end

			ValueLabel.Text = "Waiting For Key ..."

			Update()

			local Selected = nil

			while not Selected do
				local Key = UserInputService.InputBegan:Wait()

				if
					Key.KeyCode ~= Enum.KeyCode.Unknown
					and not IsBlacklist(Key.KeyCode)
					and not IsBlacklist(Key.KeyCode.Name)
				then
					Selected = Key.KeyCode
				else
					if
						Key.UserInputType == Enum.UserInputType.MouseButton1
						and not IsBlacklist(Enum.UserInputType.MouseButton1)
						and not IsBlacklist("MouseLeft")
					then
						Selected = "MouseLeft"
					elseif
						Key.UserInputType == Enum.UserInputType.MouseButton2
						and not IsBlacklist(Enum.UserInputType.MouseButton2)
						and not IsBlacklist("MouseRight")
					then
						Selected = "MouseRight"
					end
				end
			end

			local KeyName = typeof(Selected) == "string" and Selected or Selected.Name

			Config.Default = KeyName

			ValueLabel.Text = "Key: " .. Keybind.Parse(Selected)

			Update()

			IsBinding = false

			Config.Callback(KeyName)
		end)

		quintus:Clean(binda.MouseEnter:Connect(LPH_NO_VIRTUALIZE(function()
			quintus.PlayAnimate(MainLabel, quintus.ManualTween, {
				TextTransparency = 0.250,
			})
		end)))

		quintus:Clean(binda.MouseLeave:Connect(LPH_NO_VIRTUALIZE(function()
			quintus.PlayAnimate(MainLabel, quintus.ManualTween, {
				TextTransparency = 0.5,
			})
		end)))

		Keybind.SetRender(Signal:GetValue())
		Signal:Connect(Keybind.SetRender)

		function Keybind:GetValue()
			return Config.Default
		end

		function Keybind:SetValue(KeyName)
			if not KeyName then return end
			Config.Default = KeyName
			ValueLabel.Text = "Key: " .. KeyName

			Update()

			Config.Callback(Enum.KeyCode[Config.Default])
		end

		function Keybind:SetVisible(bool)
			KeybindFrame.Visible = bool
		end

		Keybind.Topic = MainLabel.Text
		function Keybind:ChangeTopic(Text)
			MainLabel.Text = Text
		end

		if Flag then
			quintus.Flags[Flag] = Keybind
		end

		return Keybind
	end

	function Items:AddColorPicker(Flag: string, Config)
		Config = quintus:ProcessParams(Config, {
			Title = "ColorPicker",
			Default = quintus.ThemeColor[quintus.CurrentTheme].Text,
			Callback = EmptyFunction,
		})

		local ParseColor = LPH_NO_VIRTUALIZE(function(val)
			if not val then
				return quintus.ThemeColor[quintus.CurrentTheme].Text
			end

			if typeof(val) == "Color3" then
				return val
			end

			if typeof(val) == "string" then
				local stat, hex = pcall(Color3.fromHex, val)

				if stat then
					return hex
				end
			end

			return quintus.ThemeColor[quintus.CurrentTheme].Text
		end)

		local ColorPicker = {}
		local ColorPickerFrame = Instance.new("Frame")
		local MainLabel = Instance.new("TextLabel")
		local ColorBox = Instance.new("Frame")
		local UICorner = Instance.new("UICorner")
		local UIStroke = Instance.new("UIStroke")

		ColorPickerFrame.Name = "ColorPickerFrame"
		ColorPickerFrame.Parent = Block
		ColorPickerFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ColorPickerFrame.BackgroundTransparency = 1.000
		ColorPickerFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ColorPickerFrame.BorderSizePixel = 0
		ColorPickerFrame.Size = UDim2.new(1, -5, 0, 20)
		ColorPickerFrame.ZIndex = Block.ZIndex + 10

		MainLabel.Name = "MainLabel"
		MainLabel.Parent = ColorPickerFrame
		MainLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		MainLabel.BackgroundTransparency = 1.000
		MainLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		MainLabel.BorderSizePixel = 0
		MainLabel.Position = UDim2.new(0, 3, 0, 5)
		MainLabel.Size = UDim2.new(0, 70, 0, 10)
		MainLabel.ZIndex = Block.ZIndex + 10
		MainLabel.Font = quintus.CurrentFont.Bd
		MainLabel.Text = Config.Title
		MainLabel.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
		MainLabel.TextSize = 12.000
		MainLabel.TextTransparency = 0.250
		MainLabel.TextXAlignment = Enum.TextXAlignment.Left
	
		quintus:AddToRegisiteryFont(MainLabel, "Bd")

		ColorBox.Name = "ColorBox"
		ColorBox.Parent = ColorPickerFrame
		ColorBox.AnchorPoint = Vector2.new(1, 0)
		ColorBox.BackgroundColor3 = ParseColor(Config.Default)
		ColorBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ColorBox.BorderSizePixel = 0
		ColorBox.Position = UDim2.new(1, -3, 0, 5)
		ColorBox.Size = UDim2.new(0, 25, 0, 12)
		ColorBox.ZIndex = Block.ZIndex + 12

		UICorner.CornerRadius = UDim.new(0, 4)
		UICorner.Parent = ColorBox

		UIStroke.Color = quintus.ThemeColor[quintus.CurrentTheme].Third
		UIStroke.Parent = ColorBox
		UIStroke.Transparency = (quintus.Stroke and 0) or 1

		quintus:Clean(ColorPickerFrame.MouseEnter:Connect(LPH_NO_VIRTUALIZE(function()
			quintus.PlayAnimate(MainLabel, quintus.ManualTween, {
				TextTransparency = 0.250,
			})
		end)))

		quintus:Clean(ColorPickerFrame.MouseLeave:Connect(LPH_NO_VIRTUALIZE(function()
			quintus.PlayAnimate(MainLabel, quintus.ManualTween, {
				TextTransparency = 0.5,
			})
		end)))

		ColorPicker.SetRender = LPH_NO_VIRTUALIZE(function(value)
			if value then
				quintus.PlayAnimate(MainLabel, quintus.ManualTween, {
					TextTransparency = 0.5,
				})

				quintus.PlayAnimate(ColorBox, quintus.ManualTween, {
					BackgroundTransparency = 0,
				})

				quintus.PlayAnimate(UIStroke, quintus.ManualTween, {
					Transparency = (quintus.Stroke and 0) or 1
				})
			else
				quintus.PlayAnimate(MainLabel, quintus.ManualTween, {
					TextTransparency = 1,
				})

				quintus.PlayAnimate(ColorBox, quintus.ManualTween, {
					BackgroundTransparency = 1,
				})

				quintus.PlayAnimate(UIStroke, quintus.ManualTween, {
					Transparency = 1,
				})
			end
		end)

		ColorPicker.SetRender(Signal:GetValue())
		Signal:Connect(ColorPicker.SetRender)

		local Block = quintus:CreateColorPicker(ColorBox)

		Config.Default = ParseColor(Config.Default)

		Block:SetValue(ParseColor(Config.Default))

		Block.Callback = LPH_NO_VIRTUALIZE(function(color: Color3)
			Config.Default = color
			ColorBox.BackgroundColor3 = ParseColor(Config.Default)

			task.spawn(Config.Callback, color)
		end)

		function ColorPicker:GetValue()
			return Config.Default
		end

		function ColorPicker:SetValue(color)
			Config.Default = ParseColor(color)

			ColorBox.BackgroundColor3 = Config.Default

			Block:SetValue(Config.Default)

			task.spawn(Config.Callback, Config.Default)
		end

		function ColorPicker:SetVisible(bool)
			ColorPickerFrame.Visible = bool
		end

		ColorPicker.Topic = MainLabel.Text
		function ColorPicker:ChangeTopic(Text)
			MainLabel.Text = Text
		end

		if Flag then
			quintus.Flags[Flag] = ColorPicker
		end

		return ColorPicker
	end

	function Items:AddDropdown(Flag: string, Config)
		Config = quintus:ProcessParams(Config, {
			Title = "Dropdown",
			Multi = false,
			Values = {},
			Default = nil,
			Option = false,
			SearchBar = true,
			AutoUpdate = false,
			Callback = EmptyFunction,
		})

		local DropdownFrame = Instance.new("Frame")
		local MainLabel = Instance.new("TextLabel")
		local SelectionBox = Instance.new("Frame")
		local UICorner = Instance.new("UICorner")
		local UIStroke = Instance.new("UIStroke")
		local ValueLabel = Instance.new("TextLabel")
		local DropdownTypeIcon = Instance.new("TextLabel")
		local LabelIcon = Instance.new("TextLabel")

		DropdownFrame.Name = "DropdownFrame"
		DropdownFrame.Parent = Block
		DropdownFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		DropdownFrame.BackgroundTransparency = 1.000
		DropdownFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		DropdownFrame.BorderSizePixel = 0
		DropdownFrame.Size = UDim2.new(1, -5, 0, 45)
		DropdownFrame.ZIndex = Block.ZIndex + 10

		MainLabel.Name = "MainLabel"
		MainLabel.Parent = DropdownFrame
		MainLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		MainLabel.BackgroundTransparency = 1.000
		MainLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		MainLabel.BorderSizePixel = 0
		MainLabel.Position = UDim2.new(0, 3, 0, 5)
		MainLabel.Size = UDim2.new(0, 70, 0, 10)
		MainLabel.ZIndex = Block.ZIndex + 10
		MainLabel.Font = quintus.CurrentFont.Bd
		MainLabel.Text = Config.Title
		MainLabel.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
		MainLabel.TextSize = 12.000
		MainLabel.TextTransparency = 0.250
		MainLabel.TextXAlignment = Enum.TextXAlignment.Left
	
		quintus:AddToRegisiteryFont(MainLabel, "Bd")

		SelectionBox.Name = "SelectionBox"
		SelectionBox.Parent = DropdownFrame
		SelectionBox.AnchorPoint = Vector2.new(0.5, 1)
		SelectionBox.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Items
		SelectionBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
		SelectionBox.BorderSizePixel = 0
		SelectionBox.Position = UDim2.new(0.5, 0, 1, -6)
		SelectionBox.Size = UDim2.new(1, -5, 0, 20)
		SelectionBox.ZIndex = Block.ZIndex + 12

		UICorner.CornerRadius = UDim.new(0, 5)
		UICorner.Parent = SelectionBox

		UIStroke.Color = quintus.ThemeColor[quintus.CurrentTheme].Third
		UIStroke.Parent = SelectionBox
		UIStroke.Transparency = (quintus.Stroke and 0) or 1

		ValueLabel.Name = "ValueLabel"
		ValueLabel.Parent = SelectionBox
		ValueLabel.AnchorPoint = Vector2.new(0, 0.5)
		ValueLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ValueLabel.BackgroundTransparency = 1.000
		ValueLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ValueLabel.BorderSizePixel = 0
		ValueLabel.Position = UDim2.new(0, 5, 0.5, 0)
		ValueLabel.Size = UDim2.new(1, 0, 0.699999988, 0)
		ValueLabel.ZIndex = Block.ZIndex + 13
		ValueLabel.Font = quintus.CurrentFont.Bd
		ValueLabel.Text = quintus:DataParser(Config.Default)
		ValueLabel.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
		ValueLabel.TextSize = 11.000
		ValueLabel.TextTransparency = 0.500
		ValueLabel.TextXAlignment = Enum.TextXAlignment.Left
	
		quintus:AddToRegisiteryFont(ValueLabel, "Bd")

		DropdownTypeIcon.Name = "DropdownTypeIcon"
		DropdownTypeIcon.Parent = SelectionBox
		DropdownTypeIcon.AnchorPoint = Vector2.new(1, 0.5)
		DropdownTypeIcon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		DropdownTypeIcon.BackgroundTransparency = 1.000
		DropdownTypeIcon.BorderColor3 = Color3.fromRGB(0, 0, 0)
		DropdownTypeIcon.BorderSizePixel = 0
		DropdownTypeIcon.Position = UDim2.new(1, -2, 0.5, 0)
		DropdownTypeIcon.Size = UDim2.new(0, 14, 0, 14)
		DropdownTypeIcon.SizeConstraint = Enum.SizeConstraint.RelativeYY
		DropdownTypeIcon.ZIndex = Block.ZIndex + 12
		DropdownTypeIcon.FontFace = quintus.BuiltInBold
		DropdownTypeIcon.Text = "chevron-small-down-bold"
		DropdownTypeIcon.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
		DropdownTypeIcon.TextScaled = false
		DropdownTypeIcon.TextSize = 12.000
		DropdownTypeIcon.TextTransparency = 0.500
		DropdownTypeIcon.TextWrapped = false

		--[[if Config.Multi then
			DropdownTypeIcon.Text = "three-bars-horizontal-bold"
		else
			DropdownTypeIcon.Text = "chevron-small-down-bold"
		end]]

		LabelIcon.Name = "LabelIcon"
		LabelIcon.Parent = DropdownFrame
		LabelIcon.AnchorPoint = Vector2.new(1, 0)
		LabelIcon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		LabelIcon.BackgroundTransparency = 1.000
		LabelIcon.BorderColor3 = Color3.fromRGB(0, 0, 0)
		LabelIcon.BorderSizePixel = 0
		LabelIcon.Position = UDim2.new(1, -6, 0, 3)
		LabelIcon.Size = UDim2.new(0, 14, 0, 14)
		LabelIcon.SizeConstraint = Enum.SizeConstraint.RelativeYY
		LabelIcon.ZIndex = Block.ZIndex + 12
		LabelIcon.FontFace = quintus.BuiltInBold
		LabelIcon.Text = "gear"
		LabelIcon.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
		LabelIcon.TextScaled = true
		LabelIcon.TextSize = 14.000
		LabelIcon.TextTransparency = 0.500
		LabelIcon.TextWrapped = true
		LabelIcon.Visible = Config.Option

		local Dropdown = {}
		local Regisitar = quintus:CreateDropdown(SelectionBox, DropdownTypeIcon, Config.SearchBar)

		Dropdown.SetRender = LPH_NO_VIRTUALIZE(function(Value)
			if Value then
				quintus.PlayAnimate(MainLabel, quintus.ManualTween, {
					TextTransparency = 0.250,
				})

				quintus.PlayAnimate(SelectionBox, quintus.ManualTween, {
					BackgroundTransparency = 0,
				})

				quintus.PlayAnimate(UIStroke, quintus.ManualTween, {
					Transparency = (quintus.Stroke and 0) or 1
				})

				quintus.PlayAnimate(ValueLabel, quintus.ManualTween, {
					TextTransparency = 0.500,
				})

				quintus.PlayAnimate(DropdownTypeIcon, quintus.ManualTween, {
					TextTransparency = 0.500,
				})

				quintus.PlayAnimate(LabelIcon, quintus.ManualTween, {
					TextTransparency = 0.500,
				})
			else
				quintus.PlayAnimate(MainLabel, quintus.ManualTween, {
					TextTransparency = 1,
				})

				quintus.PlayAnimate(SelectionBox, quintus.ManualTween, {
					BackgroundTransparency = 1,
				})

				quintus.PlayAnimate(UIStroke, quintus.ManualTween, {
					Transparency = 1,
				})

				quintus.PlayAnimate(ValueLabel, quintus.ManualTween, {
					TextTransparency = 1,
				})

				quintus.PlayAnimate(DropdownTypeIcon, quintus.ManualTween, {
					TextTransparency = 1,
				})

				quintus.PlayAnimate(LabelIcon, quintus.ManualTween, {
					TextTransparency = 1,
				})
			end
		end)

		Dropdown.SetRender(Signal:GetValue())
		Signal:Connect(Dropdown.SetRender)

		Regisitar.AutoUpdate = Config.AutoUpdate
		Regisitar.Multi = Config.Multi
		Regisitar.Callback = LPH_NO_VIRTUALIZE(function(data)
			Config.Default = data

			ValueLabel.Text = quintus:DataParser(Config.Default)

			Config.Callback(Config.Default)
		end)

		Regisitar.Default = Config.Default
		Regisitar:SetValues(Config.Values)
		Regisitar:SetDefault(Config.Default)

		function Dropdown:GetValue()
			return Config.Default
		end

		function Dropdown:SetValue(data)
			Config.Default = data

			ValueLabel.Text = quintus:DataParser(Config.Default)

			Regisitar:SetDefault(Config.Default)
			Regisitar:Generate()

			Config.Callback(Config.Default)
		end

		function Dropdown:SetValues(data)
			Config.Values = data
			Regisitar:SetValues(Config.Values)
		end

		function Dropdown:SetVisible(bool)
			DropdownFrame.Visible = bool
		end

		if Config.Option then
			Dropdown.Option = quintus:CreateOption(LabelIcon).Option
		end

		Dropdown.Topic = MainLabel.Text
		function Dropdown:ChangeTopic(Text)
			MainLabel.Text = Text
		end

		if Flag then
			quintus.Flags[Flag] = Dropdown
		end

		return Dropdown
	end

	function Items:AddButton(Text: string, Callback, notFlag: boolean)
		Callback = Callback or EmptyFunction

		local ButtonFrame = Instance.new("Frame")
		local Box = Instance.new("Frame")
		local UICorner = Instance.new("UICorner")
		local UIStroke = Instance.new("UIStroke")
		local ValueLabel = Instance.new("TextLabel")

		ButtonFrame.Name = "ButtonFrame"
		ButtonFrame.Parent = Block
		ButtonFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ButtonFrame.BackgroundTransparency = 1.000
		ButtonFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ButtonFrame.BorderSizePixel = 0
		ButtonFrame.Size = UDim2.new(1, -5, 0, 30)
		ButtonFrame.ZIndex = Block.ZIndex + 10

		Box.Name = "Box"
		Box.Parent = ButtonFrame
		Box.AnchorPoint = Vector2.new(0.5, 0.5)
		Box.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Items
		Box.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Box.BorderSizePixel = 0
		Box.Position = UDim2.new(0.5, 0, 0.5, 0)
		Box.Size = UDim2.new(1, -5, 0, 25)
		Box.ZIndex = Block.ZIndex + 12

		UICorner.CornerRadius = UDim.new(0, 7)
		UICorner.Parent = Box

		UIStroke.Color = quintus.ThemeColor[quintus.CurrentTheme].Third
		UIStroke.Parent = Box
		UIStroke.Transparency = (quintus.Stroke and 0) or 1

		ValueLabel.Name = "ValueLabel"
		ValueLabel.Parent = Box
		ValueLabel.AnchorPoint = Vector2.new(0, 0.5)
		ValueLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ValueLabel.BackgroundTransparency = 1.000
		ValueLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ValueLabel.BorderSizePixel = 0
		ValueLabel.Position = UDim2.new(0, 0, 0.5, 0)
		ValueLabel.Size = UDim2.new(1, 0, 0.699999988, 0)
		ValueLabel.ZIndex = Block.ZIndex + 13
		ValueLabel.Font = quintus.CurrentFont.Bd
		ValueLabel.Text = Text
		ValueLabel.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
		ValueLabel.TextSize = 11.000
		ValueLabel.TextTransparency = 0.500
	
		quintus:AddToRegisiteryFont(ValueLabel, "Bd")

		local Button = {}

		Button.SetRender = LPH_NO_VIRTUALIZE(function(value)
			if value then
				quintus.PlayAnimate(Box, quintus.ManualTween, {
					BackgroundTransparency = 0,
				})

				quintus.PlayAnimate(UIStroke, quintus.ManualTween, {
					Transparency = (quintus.Stroke and 0) or 1
				})

				quintus.PlayAnimate(ValueLabel, quintus.ManualTween, {
					TextTransparency = 0.500,
				})
			else
				quintus.PlayAnimate(Box, quintus.ManualTween, {
					BackgroundTransparency = 1,
				})

				quintus.PlayAnimate(UIStroke, quintus.ManualTween, {
					Transparency = 1,
				})

				quintus.PlayAnimate(ValueLabel, quintus.ManualTween, {
					TextTransparency = 1,
				})
			end
		end)

		Button.SetRender(Signal:GetValue())
		Signal:Connect(Button.SetRender)

		local root = quintus:CreateInput(
			ButtonFrame,
			LPH_NO_VIRTUALIZE(function()
				task.spawn(Callback, Button)
			end)
		)

		quintus:Clean(root.MouseEnter:Connect(function()
			quintus.PlayAnimate(ValueLabel, quintus.ManualTween, {
				TextTransparency = 0.25,
			})
		end))

		quintus:Clean(root.MouseLeave:Connect(function()
			quintus.PlayAnimate(ValueLabel, quintus.ManualTween, {
				TextTransparency = 0.500,
			})
		end))

		function Button:SetText(text)
			ValueLabel.Text = text
		end

		function Button:SetVisible(bool)
			ButtonFrame.Visible = bool
		end

		Button.Topic = ValueLabel.Text
		function Button:ChangeTopic(Text)
			ValueLabel.Text = Text
		end

		if not notFlag then
			gbFlag = gbFlag + 1
			quintus.ButtonFlags[tostring(gbFlag)] = Button
		end

		return Button
	end

	function Items:AddTextbox(Flag: string, Config, NotSaveData: boolean)
		Config = quintus:ProcessParams(Config, {
			Title = "Textbox",
			Default = "",
			Placeholder = "",
			Numeric = false,
			Option = false,
		})

		local TextboxFrame = Instance.new("Frame")
		local MainLabel = Instance.new("TextLabel")
		local FrameBox = Instance.new("Frame")
		local UICorner = Instance.new("UICorner")
		local UIStroke = Instance.new("UIStroke")
		local TextBox = Instance.new("TextBox")
		local LabelIcon = Instance.new("TextLabel")

		TextboxFrame.Name = "TextboxFrame"
		TextboxFrame.Parent = Block
		TextboxFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextboxFrame.BackgroundTransparency = 1.000
		TextboxFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextboxFrame.BorderSizePixel = 0
		TextboxFrame.Size = UDim2.new(1, -5, 0, 45)
		TextboxFrame.ZIndex = Block.ZIndex + 10

		MainLabel.Name = "MainLabel"
		MainLabel.Parent = TextboxFrame
		MainLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		MainLabel.BackgroundTransparency = 1.000
		MainLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		MainLabel.BorderSizePixel = 0
		MainLabel.Position = UDim2.new(0, 3, 0, 5)
		MainLabel.Size = UDim2.new(0, 70, 0, 10)
		MainLabel.ZIndex = Block.ZIndex + 10
		MainLabel.Font = quintus.CurrentFont.Bd
		MainLabel.Text = Config.Title
		MainLabel.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
		MainLabel.TextSize = 12.000
		MainLabel.TextTransparency = 0.250
		MainLabel.TextXAlignment = Enum.TextXAlignment.Left
	
		quintus:AddToRegisiteryFont(MainLabel, "Bd")

		FrameBox.Name = "FrameBox"
		FrameBox.Parent = TextboxFrame
		FrameBox.AnchorPoint = Vector2.new(0.5, 1)
		FrameBox.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Items
		FrameBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
		FrameBox.BorderSizePixel = 0
		FrameBox.Position = UDim2.new(0.5, 0, 1, -1)
		FrameBox.Size = UDim2.new(1, -5, 0, 22)
		FrameBox.ZIndex = Block.ZIndex + 12

		UICorner.CornerRadius = UDim.new(0, 6)
		UICorner.Parent = FrameBox

		UIStroke.Color = quintus.ThemeColor[quintus.CurrentTheme].Third
		UIStroke.Parent = FrameBox
		UIStroke.Transparency = (quintus.Stroke and 0) or 1

		TextBox.Parent = FrameBox
		TextBox.AnchorPoint = Vector2.new(0.5, 0.5)
		TextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TextBox.BackgroundTransparency = 1.000
		TextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TextBox.BorderSizePixel = 0
		TextBox.Position = UDim2.new(0.5, 0, 0.5, 0)
		TextBox.Size = UDim2.new(1, -10, 1, -2)
		TextBox.ZIndex = Block.ZIndex + 13
		TextBox.ClearTextOnFocus = false
		TextBox.Font = quintus.CurrentFont.Bd
		TextBox.PlaceholderText = Config.Placeholder
		TextBox.Text = tostring(Config.Default)
		TextBox.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
		TextBox.TextSize = 12.000
		TextBox.TextTransparency = 0.250
		TextBox.TextXAlignment = Enum.TextXAlignment.Left
	
		quintus:AddToRegisiteryFont(TextBox, "Bd")

		LabelIcon.Name = "LabelIcon"
		LabelIcon.Parent = TextboxFrame
		LabelIcon.AnchorPoint = Vector2.new(1, 0)
		LabelIcon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		LabelIcon.BackgroundTransparency = 1.000
		LabelIcon.BorderColor3 = Color3.fromRGB(0, 0, 0)
		LabelIcon.BorderSizePixel = 0
		LabelIcon.Position = UDim2.new(1, -6, 0, 3)
		LabelIcon.Size = UDim2.new(0, 14, 0, 14)
		LabelIcon.SizeConstraint = Enum.SizeConstraint.RelativeYY
		LabelIcon.ZIndex = Block.ZIndex + 12
		LabelIcon.FontFace = quintus.BuiltInBold
		LabelIcon.Text = "gear"
		LabelIcon.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
		LabelIcon.TextScaled = true
		LabelIcon.TextSize = 14.000
		LabelIcon.TextTransparency = 0.500
		LabelIcon.TextWrapped = true
		LabelIcon.Visible = Config.Option

		local TextInput = {}

		TextInput.SetRender = LPH_NO_VIRTUALIZE(function(Value)
			if Value then
				quintus.PlayAnimate(MainLabel, quintus.ManualTween, {
					TextTransparency = 0.250,
				})

				quintus.PlayAnimate(FrameBox, quintus.ManualTween, {
					BackgroundTransparency = 0,
				})

				quintus.PlayAnimate(UIStroke, quintus.ManualTween, {
					Transparency = (quintus.Stroke and 0) or 1
				})

				quintus.PlayAnimate(TextBox, quintus.ManualTween, {
					TextTransparency = 0.250,
				})

				quintus.PlayAnimate(LabelIcon, quintus.ManualTween, {
					TextTransparency = 0.500,
				})
			else
				quintus.PlayAnimate(MainLabel, quintus.ManualTween, {
					TextTransparency = 1,
				})

				quintus.PlayAnimate(FrameBox, quintus.ManualTween, {
					BackgroundTransparency = 1,
				})

				quintus.PlayAnimate(UIStroke, quintus.ManualTween, {
					Transparency = 1,
				})

				quintus.PlayAnimate(TextBox, quintus.ManualTween, {
					TextTransparency = 1,
				})

				quintus.PlayAnimate(LabelIcon, quintus.ManualTween, {
					TextTransparency = 1,
				})
			end
		end)

		TextInput.SetRender(Signal:GetValue())
		Signal:Connect(TextInput.SetRender)

		quintus:Clean(TextBox:GetPropertyChangedSignal("Text"):Connect(LPH_NO_VIRTUALIZE(function()
			local sss = quintus:ParseNumber(TextBox.Text, Config.Numeric)

			if sss then
				if not(NotSaveData) then Config.Default = sss end
				Config.Callback(sss)
			end
		end)))

		if Config.Option then
			TextInput.Option = quintus:CreateOption(LabelIcon).Option
		end

		function TextInput:SetValue(d)
			if not(NotSaveData) then Config.Default = d end
			TextBox.Text = tostring(d)
			Config.Callback(d)
		end

		function TextInput:GetValue()
			return Config.Default
		end

		function TextInput:SetVisible(bool)
			TextboxFrame.Visible = bool
		end

		TextInput.Topic = MainLabel.Text
		function TextInput:ChangeTopic(Text)
			MainLabel.Text = Text
		end

		if Flag then
			quintus.Flags[Flag] = TextInput
		end

		return TextInput
	end

	return Items
end

function quintus:ParseNumber(text, Numeric)
	if not text then
		return ""
	end

	if Numeric then
		local out = string.gsub(tostring(text), "[^0-9.]", "")

		if tonumber(out) then
			return tonumber(out)
		end

		return nil
	end

	return text
end

function quintus:DataParser(data)
	if typeof(data) == "table" then
		local main_concat = {}

		for i, v in next, data do
			if typeof(v) == "boolean" and typeof(i) ~= "number" then
				if v == true then
					table.insert(main_concat, i)
				end
			else
				table.insert(main_concat, v)
			end
		end

		return table.concat(main_concat, " , ")
	end

	return tostring(data or "None")
end

function quintus:RegisiterTab(LeftScroll: ScrollingFrame, RightScroll: ScrollingFrame, Signal, ScopeFrame: Frame)
	local Tab = {}

	function Tab:AddSection(SectionConfig)
		SectionConfig = quintus:ProcessParams(SectionConfig, {
			Title = "Section",
			Position = "left",
		})

		local MainInternalParent: Frame = (string.lower(SectionConfig.Position) == "left" and LeftScroll) or RightScroll
		local SectionFrame = Instance.new("Frame")
		local UICorner = Instance.new("UICorner")
		local ShadowLabel = Instance.new("ImageLabel")
		local HeaderFrame = Instance.new("Frame")
		local UICorner_2 = Instance.new("UICorner")
		local OuitlineFrame = Instance.new("Frame")
		local StrokeFrame = Instance.new("Frame")
		local MainLabel = Instance.new("TextLabel")
		local ElementFame = Instance.new("Frame")
		local UIListLayout = Instance.new("UIListLayout")
		local SpaceFrame = Instance.new("Frame")
		local UIStroke = Instance.new("UIStroke")

		SectionFrame.Name = "SectionFrame"
		SectionFrame.Parent = MainInternalParent
		SectionFrame.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Second
		SectionFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		SectionFrame.BorderSizePixel = 0
		SectionFrame.Size = UDim2.new(1, -10, 0, 0)
		SectionFrame.ZIndex = MainInternalParent.ZIndex + 8

		UICorner.Parent = SectionFrame

		ShadowLabel.Name = "ShadowLabel"
		ShadowLabel.Parent = SectionFrame
		ShadowLabel.AnchorPoint = Vector2.new(0.5, 0.5)
		ShadowLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ShadowLabel.BackgroundTransparency = 1.000
		ShadowLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ShadowLabel.BorderSizePixel = 0
		ShadowLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
		ShadowLabel.Size = UDim2.new(1, 45, 1, 45)
		ShadowLabel.ZIndex = MainInternalParent.ZIndex + 7
		ShadowLabel.Image = "rbxasset://textures/ui/newBkg_square@2x.png"
		ShadowLabel.ImageColor3 = Color3.fromRGB(0, 0, 0)
		ShadowLabel.ImageTransparency = 0.800
		ShadowLabel.ScaleType = Enum.ScaleType.Slice
		ShadowLabel.SliceCenter = Rect.new(11, 11, 69, 69)
		ShadowLabel.Visible = false

		HeaderFrame.Name = "HeaderFrame"
		HeaderFrame.Parent = SectionFrame
		HeaderFrame.Active = true
		HeaderFrame.AnchorPoint = Vector2.new(0.5, 0)
		HeaderFrame.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Third
		HeaderFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		HeaderFrame.BorderSizePixel = 0
		HeaderFrame.ClipsDescendants = true
		HeaderFrame.Position = UDim2.new(0.5, 0, 0, 0)
		HeaderFrame.Size = UDim2.new(1, 0, 0, 20)
		HeaderFrame.ZIndex = MainInternalParent.ZIndex + 9

		UICorner_2.Parent = HeaderFrame

		OuitlineFrame.Name = "OuitlineFrame"
		OuitlineFrame.Parent = HeaderFrame
		OuitlineFrame.Active = true
		OuitlineFrame.AnchorPoint = Vector2.new(0.5, 0)
		OuitlineFrame.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Third
		OuitlineFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		OuitlineFrame.BorderSizePixel = 0
		OuitlineFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
		OuitlineFrame.Size = UDim2.new(1, 0, 0, 40)
		OuitlineFrame.ZIndex = MainInternalParent.ZIndex + 9

		StrokeFrame.Name = "StrokeFrame"
		StrokeFrame.Parent = HeaderFrame
		StrokeFrame.AnchorPoint = Vector2.new(0.5, 1)
		StrokeFrame.BackgroundColor3 = quintus.AccentColor
		StrokeFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		StrokeFrame.BorderSizePixel = 0
		StrokeFrame.Position = UDim2.new(0.5, 0, 1, 0)
		StrokeFrame.Size = UDim2.new(1, 0, 0, 1)
		StrokeFrame.ZIndex = MainInternalParent.ZIndex + 11
		StrokeFrame.Visible = quintus.StrokeFrame

		quintus:AddToRegisiteryColor(StrokeFrame, "BackgroundColor3")

		MainLabel.Name = "MainLabel"
		MainLabel.Parent = HeaderFrame
		MainLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		MainLabel.BackgroundTransparency = 1.000
		MainLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		MainLabel.BorderSizePixel = 0
		MainLabel.Position = UDim2.new(0, 5, 0.18, 0)
		MainLabel.Size = UDim2.new(1, -5, 0, 12)
		MainLabel.ZIndex = MainInternalParent.ZIndex + 9
		MainLabel.Font = quintus.CurrentFont.Bd
		MainLabel.Text = SectionConfig.Title
		MainLabel.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
		MainLabel.TextSize = 11.000
		MainLabel.TextTransparency = 0.200
		MainLabel.TextXAlignment = Enum.TextXAlignment.Left
	
		quintus:AddToRegisiteryFont(MainLabel, "Bd")

		ElementFame.Name = "ElementFame"
		ElementFame.Parent = SectionFrame
		ElementFame.AnchorPoint = Vector2.new(0.5, 0)
		ElementFame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ElementFame.BackgroundTransparency = 1.000
		ElementFame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ElementFame.BorderSizePixel = 0
		ElementFame.ClipsDescendants = true
		ElementFame.Position = UDim2.new(0.5, 0, 0, 25)
		ElementFame.Size = UDim2.new(1, -5, 1, -25)
		ElementFame.ZIndex = MainInternalParent.ZIndex + 9

		UIListLayout.Parent = ElementFame
		UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		UIListLayout.Padding = UDim.new(0, 5)

		SpaceFrame.Name = "SpaceFrame"
		SpaceFrame.Parent = ElementFame
		SpaceFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		SpaceFrame.BackgroundTransparency = 1.000
		SpaceFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		SpaceFrame.BorderSizePixel = 0

		UIStroke.Color = quintus.ThemeColor[quintus.CurrentTheme].Third
		UIStroke.Parent = SectionFrame
		UIStroke.Transparency = (quintus.Stroke and 0) or 1

		local UpdateScale = LPH_NO_VIRTUALIZE(function()
			quintus.PlayAnimate(SectionFrame, quintus.ManualTween, {
				Size = UDim2.new(1, -10, 0, math.max(UIListLayout.AbsoluteContentSize.Y + 35, 25)),
			})
		end)

		UpdateScale()

		quintus:Clean(UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(UpdateScale))

		local MainElements = quintus:RegisiterItems(ElementFame, Signal)

		MainElements.SetRender = LPH_NO_VIRTUALIZE(function(value)
			if value then
				quintus.PlayAnimate(SectionFrame, quintus.ManualTween, {
					BackgroundTransparency = 0,
				})

				quintus.PlayAnimate(ShadowLabel, quintus.ManualTween, {
					ImageTransparency = 0.8,
				})

				quintus.PlayAnimate(HeaderFrame, quintus.ManualTween, {
					BackgroundTransparency = 0,
				})

				quintus.PlayAnimate(OuitlineFrame, quintus.ManualTween, {
					BackgroundTransparency = 0,
				})

				quintus.PlayAnimate(StrokeFrame, quintus.ManualTween, {
					BackgroundTransparency = 0,
				})

				quintus.PlayAnimate(UIStroke, quintus.ManualTween, {
					Transparency = (quintus.Stroke and 0) or 1
				})

				quintus.PlayAnimate(MainLabel, quintus.ManualTween, {
					TextTransparency = 0.200,
				})

				quintus.PlayAnimate(ScopeFrame, quintus.SlowyTween, {
					Position = UDim2.new(ScopeFrame.Position.X.Scale, ScopeFrame.Position.X.Offset, 0.5, ScopeFrame.Position.Y.Offset),
				})
			else
				quintus.PlayAnimate(ScopeFrame, quintus.SlowyTween, {
					Position = UDim2.new(ScopeFrame.Position.X.Scale, ScopeFrame.Position.X.Offset, 0.525, ScopeFrame.Position.Y.Offset),
				})

				quintus.PlayAnimate(SectionFrame, quintus.ManualTween, {
					BackgroundTransparency = 1,
				})

				quintus.PlayAnimate(ShadowLabel, quintus.ManualTween, {
					ImageTransparency = 1,
				})

				quintus.PlayAnimate(HeaderFrame, quintus.ManualTween, {
					BackgroundTransparency = 1,
				})

				quintus.PlayAnimate(OuitlineFrame, quintus.ManualTween, {
					BackgroundTransparency = 1,
				})

				quintus.PlayAnimate(StrokeFrame, quintus.ManualTween, {
					BackgroundTransparency = 1,
				})

				quintus.PlayAnimate(UIStroke, quintus.ManualTween, {
					Transparency = 1,
				})

				quintus.PlayAnimate(MainLabel, quintus.ManualTween, {
					TextTransparency = 1,
				})
			end
		end)

		MainElements.SetRender(Signal:GetValue())
		Signal:Connect(MainElements.SetRender)

		function MainElements:SetText(data)
			SectionConfig.Title = tostring(data)
			MainLabel.Text = SectionConfig.Title
		end

		MainElements.Remove = function()
			SectionFrame:Destroy()
		end

		MainElements.SetVisible = function(bool)
			SectionFrame.Visible = bool
		end

		return MainElements
	end

	return Tab
end

function quintus:CreateNotification()
    function Create_Ripple(Parent)
        Parent.ClipsDescendants = true

        local ripple = Instance.new("Frame")
        local UICorner = Instance.new("UICorner")

        ripple.Active = false
        ripple.Name = "ripple"
        ripple.Parent = Parent
        ripple.ZIndex = Parent.ZIndex or 7
        ripple.AnchorPoint = Vector2.new(0.5, 0.5)
        ripple.Size = UDim2.new(0,0,0,0)
        ripple.SizeConstraint = Enum.SizeConstraint.RelativeYY

        UICorner.CornerRadius = UDim.new(0.25, 0)
        UICorner.Parent = ripple

        local buttonAbsoluteSize = Parent.AbsoluteSize
        local buttonAbsolutePosition = Parent.AbsolutePosition

        local mouseAbsolutePosition = Vector2.new(Mouse.X, Mouse.Y)
        local mouseRelativePosition = (mouseAbsolutePosition - buttonAbsolutePosition)

        ripple.BackgroundTransparency = 0.84
        ripple.Position = UDim2.new(0, mouseRelativePosition.X, 0, mouseRelativePosition.Y)
        ripple.Parent = Parent

        local Size_UP = UDim2.new(50,0,50,0)

        TweenService:Create(ripple,TweenInfo.new(2),{Size = Size_UP,BackgroundTransparency = 1}):Play()

        game:GetService('Debris'):AddItem(ripple,2.2)
    end

    local NotificationMeta = {};
    local Notification = Instance.new("ScreenGui")
    local Block = Instance.new("Frame")
    local UIListLayout = Instance.new("UIListLayout")

    Notification.Name = "Notification"
    Notification.Parent = CoreGui;
    Notification.ResetOnSpawn = false;
    Notification.ZIndexBehavior = Enum.ZIndexBehavior.Global;

    Block.Name = "Block"
    Block.Parent = Notification
    Block.AnchorPoint = Vector2.new(1, 1)
    Block.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Block.BackgroundTransparency = 1.000
    Block.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Block.BorderSizePixel = 0
    Block.Position = UDim2.new(1, 0, 0.75, 0)
    Block.Size = UDim2.new(0.100000001, 150, 0, 150)
    Block.ZIndex = -5

    UIListLayout.Parent = Block
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
    UIListLayout.Padding = UDim.new(0,5);

    NotificationMeta.Root = Notification;

    function NotificationMeta.new(setup)
        setup = setup or {};
        setup.Title = setup.Title or "Notification";
        setup.Description = setup.Description;
        setup.Dialog = setup.Dialog or false;
        setup.Buttons = setup.Buttons or {};
        setup.Duration = setup.Duration or 3;

        local Notification = Instance.new("Frame")
        local Frame = Instance.new("Frame")
        local Header = Instance.new("Frame")
        local UICorner = Instance.new("UICorner")
        local HeadText = Instance.new("TextLabel")
        local DescriptionText = Instance.new("TextLabel")
        local Dialog = Instance.new("Frame")
        local UIListLayout = Instance.new("UIListLayout")
        local UICorner_2 = Instance.new("UICorner")
        local LeftButton = Instance.new("Frame")
        local UICorner_3 = Instance.new("UICorner")
        local Button = Instance.new("TextButton")
        local UIGradient = Instance.new("UIGradient")
        local LeftButton_2 = Instance.new("Frame")
        local UICorner_4 = Instance.new("UICorner")
        local Button_2 = Instance.new("TextButton")
        local UIGradient_2 = Instance.new("UIGradient")
		local Icon = Instance.new("TextLabel")
        local UIListLayout2 = Instance.new("UIListLayout")
        local UIGradient = Instance.new("UIGradient")


        Notification.Name = "Notification"
        Notification.Parent = Block
        Notification.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Main
        Notification.BorderColor3 = Color3.fromRGB(0, 0, 0)
        Notification.BorderSizePixel = 0
        Notification.ClipsDescendants = true
        Notification.Position = UDim2.new(0, 0, 0.333333343, 0)
        Notification.Size = UDim2.new(1, 0, 0, 0)
        Notification.ZIndex = 57

        Frame.Parent = Notification
        Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
        Frame.BorderSizePixel = 0
        Frame.Size = UDim2.new(1, 0, 0, 2)
        Frame.ZIndex = 58

        UIGradient.Color = ColorSequence.new{
            ColorSequenceKeypoint.new(0.00, (quintus.AccentColor or Color3.fromRGB(0, 255, 132))),
            ColorSequenceKeypoint.new(0.50, (quintus.AccentColor or Color3.fromRGB(0, 255, 132))),
            ColorSequenceKeypoint.new(0.90, quintus.ThemeColor[quintus.CurrentTheme].Main),
            ColorSequenceKeypoint.new(1.00, quintus.ThemeColor[quintus.CurrentTheme].Main)
        };UIGradient.Parent = Frame

        UICorner.CornerRadius = UDim.new(0, 4)
        UICorner.Parent = Notification

        Header.Parent = Notification
        Header.AnchorPoint = Vector2.new(0.5, 0)
        Header.BackgroundTransparency = 1
        Header.BorderColor3 = Color3.fromRGB(0, 0, 0)
        Header.BorderSizePixel = 0
        Header.Position = UDim2.new(0.5, 0, 0, 7)
        Header.Size = UDim2.new(0.975000024, 0, 0, 15)
        Header.ZIndex = 59

        UIListLayout2.Parent = Header
        UIListLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Left
        UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
        UIListLayout2.VerticalAlignment = Enum.VerticalAlignment.Top
        UIListLayout2.Padding = UDim.new(0,4);
        UIListLayout2.FillDirection = Enum.FillDirection.Horizontal

        if setup.Icon then
            Icon.Name = "Icon"
            Icon.Parent = Header
            Icon.AnchorPoint = Vector2.new(0.5, 0.5)
            Icon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            Icon.BackgroundTransparency = 1.000
            Icon.BorderColor3 = Color3.fromRGB(0, 0, 0)
            Icon.BorderSizePixel = 0
            Icon.Position = UDim2.new(0, 6, 0, 4)
            Icon.Size = UDim2.new(0, 14, 0, 14)
            Icon.ZIndex = 8
            Icon.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
            Icon.TextScaled = true
            Icon.TextSize = 14.000
            Icon.TextWrapped = true
            Icon.ZIndex = 100

            quintus:SetIconMode(Icon, setup.Icon)
        end

        HeadText.Name = "HeadText"
        HeadText.Parent = Header
        HeadText.AnchorPoint = Vector2.new(0.5, 0)
        HeadText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        HeadText.BackgroundTransparency = 1.000
        HeadText.BorderColor3 = Color3.fromRGB(0, 0, 0)
        HeadText.BorderSizePixel = 0
        HeadText.Position = UDim2.new(0.5, 0, 0, 1)
        HeadText.Size = UDim2.new(0.975000024, 0, 0, 13)
        HeadText.ZIndex = 60
        HeadText.Font = quintus.CurrentFont.Bd
        HeadText.Text = setup.Title
        HeadText.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
        HeadText.TextSize = 14.000
        HeadText.TextWrapped = true
        HeadText.TextXAlignment = Enum.TextXAlignment.Left
	
		quintus:AddToRegisiteryFont(HeadText, "Bd")

        if setup.Description then
            DescriptionText.Name = "DescriptionText"
            DescriptionText.Parent = Notification
            DescriptionText.AnchorPoint = Vector2.new(0.5, 0)
            DescriptionText.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            DescriptionText.BackgroundTransparency = 1.000
            DescriptionText.BorderColor3 = Color3.fromRGB(0, 0, 0)
            DescriptionText.BorderSizePixel = 0
            DescriptionText.Position = UDim2.new(0.5, 0, 0, 22)
            DescriptionText.Size = UDim2.new(0.975000024, 0, 0, 15)
            DescriptionText.ZIndex = 59
            DescriptionText.Font = quintus.CurrentFont.Bd
            DescriptionText.Text = setup.Description
            DescriptionText.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
            DescriptionText.TextSize = 14.000
            DescriptionText.TextTransparency = 0.400
            DescriptionText.TextWrapped = true
            DescriptionText.TextXAlignment = Enum.TextXAlignment.Left
	
			quintus:AddToRegisiteryFont(DescriptionText, "Bd")
        end;

        if setup.Dialog then
            Dialog.Name = "Dialog"
            Dialog.Parent = Notification
            Dialog.AnchorPoint = Vector2.new(0.5, 1)
            Dialog.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
            Dialog.BorderColor3 = Color3.fromRGB(0, 0, 0)
            Dialog.BorderSizePixel = 0
            Dialog.Position = UDim2.new(0.5, 0, 1,500)
            Dialog.Size = UDim2.new(0.949999988, 0, 0, 0)
            Dialog.ZIndex = 60
        end;

        UIListLayout.Parent = Dialog
        UIListLayout.FillDirection = Enum.FillDirection.Horizontal
        UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
        UIListLayout.Padding = UDim.new(0, 5)
        UIListLayout.Wraps = true;

        UICorner_2.CornerRadius = UDim.new(0, 2)
        UICorner_2.Parent = Dialog

        local Update = function()
            HeadText.Size = UDim2.new(0.975000024, 0, 0, TextService:GetTextSize(
				HeadText.Text,
				HeadText.TextSize,
				HeadText.Font,
				Vector2.new(math.huge, math.huge)
			).Y - 1);
            DescriptionText.Size = UDim2.new(0.975000024, 0, 0, TextService:GetTextSize(
				DescriptionText.Text,
				DescriptionText.TextSize,
				DescriptionText.Font,
				Vector2.new(math.huge, math.huge)
			).Y + 1);

            local Size = 13;

            Size += HeadText.AbsoluteSize.Y + 1;

            if setup.Description then
                Size += TextService:GetTextSize(
				DescriptionText.Text,
				DescriptionText.TextSize,
				DescriptionText.Font,
				Vector2.new(math.huge, math.huge)
			).Y + 1;
            end

            if setup.Dialog then
                Size += UIListLayout.AbsoluteContentSize.Y + 15;
                TweenService:Create(Dialog , TweenInfo.new(0.25) , {
                    Position = UDim2.new(0.5, 0, 1, -5)
                }):Play()
            end;

            local LastSize = Size + 5

            TweenService:Create(Notification , TweenInfo.new(0.75,Enum.EasingStyle.Quint) , {
                Size = UDim2.new(1, 47, 0, LastSize)
            }):Play()
        end;

        local CloseNotifi = function()

            TweenService:Create(Notification , TweenInfo.new(0.75,Enum.EasingStyle.Quint) , {
                Size = UDim2.new(1, 47, 0, 0)
            }):Play()

            TweenService:Create(Dialog , TweenInfo.new(0.15) , {
                Position = UDim2.new(0.5, 0, 1, 100)
            }):Play()

            TweenService:Create(Frame , TweenInfo.new(0.1) , {
                BackgroundTransparency = 1
            }):Play()

            task.delay(0.75,function()
                Notification:Destroy();
            end)
        end;


        if setup.Dialog then
            local newButton = function(text)
                local DialogButton = Instance.new("Frame")
                local UICorner = Instance.new("UICorner")
                local Button = Instance.new("TextButton")

                DialogButton.Name = "DialogButton"
                DialogButton.Parent = Dialog
                DialogButton.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Main
                DialogButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
                DialogButton.BorderSizePixel = 0
                DialogButton.Size = UDim2.fromOffset(120,20)
                DialogButton.ZIndex = 61

                UICorner.CornerRadius = UDim.new(0, 2)
                UICorner.Parent = DialogButton

                Button.Name = "Button"
                Button.Parent = DialogButton
                Button.AnchorPoint = Vector2.new(0.5, 0.5)
                Button.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Main
                Button.BackgroundTransparency = 1.000
                Button.BorderColor3 = Color3.fromRGB(0, 0, 0)
                Button.BorderSizePixel = 0
                Button.Position = UDim2.new(0.5, 0, 0.5, 0)
                Button.Size = UDim2.new(1, 0, 0.600000024, 0)
                Button.ZIndex = 62
                Button.Font = quintus.CurrentFont.Bd
                Button.Text = text
                Button.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
                Button.TextSize = 14.000
	
				quintus:AddToRegisiteryFont(Button, "Bd")

                local textsize = TextService:GetTextSize(
                    Button.Text,
                    Button.TextSize,
                    Button.Font,
                    Vector2.new(math.huge, math.huge)
                )
                DialogButton.Size = UDim2.fromOffset(math.max(textsize.X , 120) + 1,20)

                Button.MouseEnter:Connect(function()
                    TweenService:Create(DialogButton , TweenInfo.new(0.1),{
                        BackgroundColor3 = Color3.fromRGB(62,62,62)
                    }):Play()

                    TweenService:Create(Button , TweenInfo.new(0.1),{
                        TextColor3 = quintus.AccentColor
                    }):Play()
                end)

                Button.MouseLeave:Connect(function()
                    TweenService:Create(DialogButton , TweenInfo.new(0.1),{
                        BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Main
                    }):Play()

                    TweenService:Create(Button , TweenInfo.new(0.1),{
                        TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
                    }):Play()
                end)

                Button.MouseButton1Click:Connect(function()
                    Create_Ripple(DialogButton)	
                end);

                return Button;
            end;

            for i,v in next,setup.Buttons do
                local button = newButton(v.Title);

                button.MouseButton1Click:Connect(function()

                    CloseNotifi();

                    if v.Callback then
                        v.Callback();
                    end;
                end)
            end;

            Dialog.Size = UDim2.new(0.95, 0, 0, UIListLayout.AbsoluteContentSize.Y + 14);
        end

        Update()

        if setup.Dialog then
            Dialog.Size = UDim2.new(0.95, 0, 0, UIListLayout.AbsoluteContentSize.Y + 14);

            UIListLayout:GetPropertyChangedSignal('AbsoluteContentSize'):Connect(function()
                Dialog.Size = UDim2.new(0.95, 0, 0, UIListLayout.AbsoluteContentSize.Y + 14);
                Update()
            end)
        else
            task.spawn(function()
                task.wait(setup.Duration);
                CloseNotifi();
            end)
        end;

        return {
            Close = CloseNotifi,
            Update = Update,
            EditTitle = function(std)	
                HeadText.Text = std;
            end,
            EditDescription = function(std)	
                DescriptionText.Text = std;
            end,
        }
    end;

    return NotificationMeta;
end;

local GlobalNotify = quintus:CreateNotification()
local GlobalWatermark = loadstring(getGit('Alchemy', 'ui/watermark.luau'))()
quintus:Clean(GlobalWatermark)

function quintus:CreateWindow(Config)
	Config = quintus:ProcessParams(Config, {
		TabPosition = "Center", -- "Left" , "Center" , "Right"
		WaitForLoad = false,
	})
	
	local Window = {
		TabRegistry = {},
		Status = true,
		Size = quintus.RealSize,
		TabPosition = Config.TabPosition,
		Signal = quintus:CreateSignal(true),
		CurrentTab = 1,
	}

	local getlogo = LPH_NO_VIRTUALIZE(function(id)
		if not isfolder("alchemy") then
			makefolder("alchemy")
		end

		if not isfolder("alchemy/smartlogo_26") then
			makefolder("alchemy/smartlogo_26")
		end

		if isfile("alchemy/smartlogo_26/" .. id) then
			return getcustomasset("alchemy/smartlogo_26/" .. id)
		else
			writefile(
				"alchemy/smartlogo_26/" .. id,
				getGit('Alchemy', "ui/quintus/smart_logo.26/" .. id)
			)
			return getcustomasset("alchemy/smartlogo_26/" .. id)
		end

		return ""
	end)

    local banned = function()
		if not isfolder("alchemy") then
			makefolder("alchemy")
		end

		if not isfile("alchemy/premium.txt") then
			writefile("alchemy/premium.txt", math.random(10000, 99999))
		end
	end
    
	local secr = rawget(Config, "bin")
	if
		not secr
		or typeof(secr) ~= "string"
		or typeof(secr) == "table"
		or (typeof(secr) == "string" and secr ~= data_e[7][1])
        or isfile("alchemy/premium.txt")
	then
		data_e = {"Mai du rai?"}
        task.spawn(banned)
        task.spawn(function()
            errorMessage("Alchemy", "<b>(ERROR-002)</b>\nInvalid Client Behavior\n<i>#10011011101001</i>")
        end)
        
        error(":>")
		return
	end
	data_e = {"Mai du rai?"}

	function Window:IsFirstTab()
		return #Window.TabRegistry == 0
	end

	local MainFrame = Instance.new("Frame")
	local UICorner = Instance.new("UICorner")
	local HeaderFrame = Instance.new("Frame")
	local UICorner_2 = Instance.new("UICorner")
	local OuitlineFrame = Instance.new("Frame")
	local StrokeFrame = Instance.new("Frame")
	local LogoImage = Instance.new("ImageLabel")
	local LogoImage2 = Instance.new("ImageLabel")
	local BottomFrame = Instance.new("Frame")
	local UICorner_3 = Instance.new("UICorner")
	local OuitlineFrame_2 = Instance.new("Frame")
	local StrokeFrame_2 = Instance.new("Frame")
	local ScrollingFrame = Instance.new("ScrollingFrame")
	local UIListLayout = Instance.new("UIListLayout")
	local TabOverrideFrame = Instance.new("Frame")
	local UIStroke = Instance.new("UIStroke")

	local BackgroundImage = Instance.new("ImageLabel")
	local BackgroundCorner = Instance.new("UICorner")

	StrokeFrame.Visible = quintus.StrokeFrame
	StrokeFrame_2.Visible = quintus.StrokeFrame

	local TurnOffAllTab = LPH_NO_VIRTUALIZE(function(Index, Value)
		Value:SetRender(false)
	end)

	Window.SetRender = LPH_NO_VIRTUALIZE(function(self, Value)
		Window.Signal:SetValue(Value)

		if Value then
			local CurrentTab = Window.TabRegistry[Window.CurrentTab]

			if CurrentTab then
				CurrentTab:SetRender(true)
			end

			quintus.PlayAnimate(MainFrame, quintus.ManualTween, {
				BackgroundTransparency = 0,
				Size = quintus.RealSize,
			})

			quintus.PlayAnimate(HeaderFrame, quintus.ManualTween, {
				BackgroundTransparency = 0,
			})

			quintus.PlayAnimate(OuitlineFrame, quintus.ManualTween, {
				BackgroundTransparency = 0,
			})

			quintus.PlayAnimate(StrokeFrame, quintus.ManualTween, {
				BackgroundTransparency = 0,
			})

			quintus.PlayAnimate(LogoImage, quintus.ManualTween, {
				ImageTransparency = 0,
			})

			quintus.PlayAnimate(LogoImage2, quintus.ManualTween, {
				ImageTransparency = 0,
			})

			quintus.PlayAnimate(BottomFrame, quintus.ManualTween, {
				BackgroundTransparency = 0,
			})

			quintus.PlayAnimate(ScrollingFrame, quintus.SlowyTween, {
				Position = UDim2.fromScale(0.5, 0.5),
			})

			quintus.PlayAnimate(OuitlineFrame_2, quintus.ManualTween, {
				BackgroundTransparency = 0,
			})

			quintus.PlayAnimate(StrokeFrame_2, quintus.ManualTween, {
				BackgroundTransparency = 0,
			})

			quintus.PlayAnimate(UIStroke, quintus.ManualTween, {
				Transparency = (quintus.Stroke and 0) or 1
			})
		else
			quintus.PlayAnimate(MainFrame, quintus.ManualTween, {
				BackgroundTransparency = 1,
				Size = (quintus.RealSize + UDim2.fromOffset(-5, -5)),
			})

			quintus.PlayAnimate(HeaderFrame, quintus.ManualTween, {
				BackgroundTransparency = 1,
			})

			quintus.PlayAnimate(OuitlineFrame, quintus.ManualTween, {
				BackgroundTransparency = 1,
			})

			quintus.PlayAnimate(StrokeFrame, quintus.ManualTween, {
				BackgroundTransparency = 1,
			})

			quintus.PlayAnimate(LogoImage, quintus.ManualTween, {
				ImageTransparency = 1,
			})

			quintus.PlayAnimate(LogoImage2, quintus.ManualTween, {
				ImageTransparency = 1,
			})

			quintus.PlayAnimate(BottomFrame, quintus.ManualTween, {
				BackgroundTransparency = 1,
			})

			quintus.PlayAnimate(OuitlineFrame_2, quintus.ManualTween, {
				BackgroundTransparency = 1,
			})

			quintus.PlayAnimate(ScrollingFrame, quintus.ManualTween, {
				Position = UDim2.fromScale(0.5, 1.5),
			})

			quintus.PlayAnimate(StrokeFrame_2, quintus.ManualTween, {
				BackgroundTransparency = 1,
			})

			quintus.PlayAnimate(UIStroke, quintus.ManualTween, {
				Transparency = 1,
			})

			for i, v in next, Window.TabRegistry do
				TurnOffAllTab(i, v)
			end
		end
	end)

	quintus:Clean(MainFrame:GetPropertyChangedSignal("BackgroundTransparency"):Connect(LPH_NO_VIRTUALIZE(function()
		if MainFrame.BackgroundTransparency > 0.9 then
			MainFrame.Visible = false
			MainFrame.Parent = nil
		else
			MainFrame.Visible = true
			MainFrame.Parent = quintus.ScreenGui
		end
	end)))

	MainFrame.Name = quintus.RandomString()
	MainFrame.Parent = quintus.ScreenGui
	MainFrame.Active = true
	MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	MainFrame.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Main
	MainFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	MainFrame.BorderSizePixel = 0
	MainFrame.ClipsDescendants = true
	MainFrame.Position = UDim2.new(255, 0, 255, 0)
	MainFrame.Size = quintus.RealSize

	quintus.MainFrame = MainFrame

	quintus.Drag(HeaderFrame, MainFrame, 0.05)

	UICorner.Parent = MainFrame

	BackgroundImage.Parent = MainFrame
	BackgroundImage.Name = "Background"
	BackgroundImage.AnchorPoint = Vector2.new(0.5, 0.5)
	BackgroundImage.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	BackgroundImage.BorderColor3 = Color3.fromRGB(0, 0, 0)
	BackgroundImage.BorderSizePixel = 0
	BackgroundImage.Position = UDim2.new(0.499310344, 0, 0.5, 0)
	BackgroundImage.Size = UDim2.new(1, 0, 1, 0)
	BackgroundImage.Image = ""
	BackgroundImage.Visible = quintus.BackgroundVisible
	BackgroundImage.ImageTransparency = quintus.BackgroundOpacity

	quintus.BackgroundImage = BackgroundImage

	BackgroundCorner.Parent = BackgroundImage
	BackgroundCorner.CornerRadius = UDim.new(0, 12)

	HeaderFrame.Name = "HeaderFrame"
	HeaderFrame.Parent = MainFrame
	HeaderFrame.Active = true
	HeaderFrame.AnchorPoint = Vector2.new(0.5, 0)
	HeaderFrame.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Third
	HeaderFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	HeaderFrame.BorderSizePixel = 0
	HeaderFrame.ClipsDescendants = true
	HeaderFrame.Position = UDim2.new(0.5, 0, 0, 0)
	HeaderFrame.Size = UDim2.new(1, 0, 0, 41)
	HeaderFrame.ZIndex = 15

	UICorner_2.Parent = HeaderFrame

	OuitlineFrame.Name = "OuitlineFrame"
	OuitlineFrame.Parent = HeaderFrame
	OuitlineFrame.Active = true
	OuitlineFrame.AnchorPoint = Vector2.new(0.5, 0)
	OuitlineFrame.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Third
	OuitlineFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	OuitlineFrame.BorderSizePixel = 0
	OuitlineFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
	OuitlineFrame.Size = UDim2.new(1, 0, 0, 40)
	OuitlineFrame.ZIndex = 14

	StrokeFrame.Name = "StrokeFrame"
	StrokeFrame.Parent = HeaderFrame
	StrokeFrame.AnchorPoint = Vector2.new(0.5, 1)
	StrokeFrame.BackgroundColor3 = quintus.AccentColor
	StrokeFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	StrokeFrame.BorderSizePixel = 0
	StrokeFrame.Position = UDim2.new(0.5, 0, 1, 0)
	StrokeFrame.Size = UDim2.new(1, 0, 0, 1)
	StrokeFrame.ZIndex = 16
	StrokeFrame.Visible = quintus.StrokeFrame

	quintus:AddToRegisiteryColor(StrokeFrame, "BackgroundColor3")

	LogoImage.Name = "LogoImage"
	LogoImage.Parent = HeaderFrame
	LogoImage.AnchorPoint = Vector2.new(0, 0.5)
	LogoImage.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	LogoImage.BackgroundTransparency = 1.000
	LogoImage.BorderColor3 = Color3.fromRGB(0, 0, 0)
	LogoImage.BorderSizePixel = 0
	LogoImage.Position = UDim2.new(0, 10, 0.5, 0)
	LogoImage.Size = UDim2.new(0, 115, 1, -15)
	LogoImage.ZIndex = 16
	LogoImage.Image = getlogo("static_part.png") --getlogo("static_part.png") --getlogo("flat_logo.png")
	LogoImage.ScaleType = Enum.ScaleType.Fit

	LogoImage2.Name = "LogoImage2"
	LogoImage2.Parent = HeaderFrame
	LogoImage2.AnchorPoint = Vector2.new(0, 0.5)
	LogoImage2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	LogoImage2.BackgroundTransparency = 1.000
	LogoImage2.BorderColor3 = Color3.fromRGB(0, 0, 0)
	LogoImage2.BorderSizePixel = 0
	LogoImage2.Position = UDim2.new(0, 10, 0.5, 0)
	LogoImage2.Size = UDim2.new(0, 115, 1, -15)
	LogoImage2.ZIndex = 16
	LogoImage2.Image = getlogo("colors_part.png") --getlogo("colors_part.png")
	LogoImage2.ScaleType = Enum.ScaleType.Fit
	LogoImage2.ImageColor3 = quintus.AccentColor

	quintus:AddToRegisiteryColor(LogoImage2, "ImageColor3")

	BottomFrame.Name = "BottomFrame"
	BottomFrame.Parent = MainFrame
	BottomFrame.Active = true
	BottomFrame.AnchorPoint = Vector2.new(0.5, 1)
	BottomFrame.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Third
	BottomFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	BottomFrame.BorderSizePixel = 0
	BottomFrame.ClipsDescendants = true
	BottomFrame.Position = UDim2.new(0.5, 0, 1, 0)
	BottomFrame.Size = UDim2.new(1, 0, 0, 50)
	BottomFrame.ZIndex = 3 + 100

	UICorner_3.Parent = BottomFrame

	OuitlineFrame_2.Name = "OuitlineFrame"
	OuitlineFrame_2.Parent = BottomFrame
	OuitlineFrame_2.Active = true
	OuitlineFrame_2.AnchorPoint = Vector2.new(0.5, 1)
	OuitlineFrame_2.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Third
	OuitlineFrame_2.BorderColor3 = Color3.fromRGB(0, 0, 0)
	OuitlineFrame_2.BorderSizePixel = 0
	OuitlineFrame_2.Position = UDim2.new(0.5, 0, 0.5, 0)
	OuitlineFrame_2.Size = UDim2.new(1, 0, 0, 40)
	OuitlineFrame_2.ZIndex = 100

	StrokeFrame_2.Name = "StrokeFrame"
	StrokeFrame_2.Parent = BottomFrame
	StrokeFrame_2.AnchorPoint = Vector2.new(0.5, 0)
	StrokeFrame_2.BackgroundColor3 = quintus.AccentColor
	StrokeFrame_2.BorderColor3 = Color3.fromRGB(0, 0, 0)
	StrokeFrame_2.BorderSizePixel = 0
	StrokeFrame_2.Position = UDim2.new(0.5, 0, 0, 0)
	StrokeFrame_2.Size = UDim2.new(1, 0, 0, 1)
	StrokeFrame_2.ZIndex = 4
	StrokeFrame_2.Visible = quintus.StrokeFrame

	quintus:AddToRegisiteryColor(StrokeFrame_2, "BackgroundColor3")

	ScrollingFrame.Parent = BottomFrame
	ScrollingFrame.Active = true
	ScrollingFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	ScrollingFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ScrollingFrame.BackgroundTransparency = 1.000
	ScrollingFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ScrollingFrame.BorderSizePixel = 0
	ScrollingFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
	ScrollingFrame.Size = UDim2.new(1, -10, 1, -10)
	ScrollingFrame.ZIndex = 5 + 100
	ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
	ScrollingFrame.ScrollBarThickness = 0

	UIListLayout.Parent = ScrollingFrame
	UIListLayout.FillDirection = Enum.FillDirection.Horizontal

	xpcall(
		LPH_NO_VIRTUALIZE(function()
			UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment[Config.TabPosition]
		end),
		LPH_NO_VIRTUALIZE(function()
			UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		end)
	)

	UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	UIListLayout.Padding = UDim.new(0, 5)

	TabOverrideFrame.Name = "TabOverrideFrame"
	TabOverrideFrame.Parent = MainFrame
	TabOverrideFrame.AnchorPoint = Vector2.new(0.5, 0)
	TabOverrideFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	TabOverrideFrame.BackgroundTransparency = 1.000
	TabOverrideFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	TabOverrideFrame.BorderSizePixel = 0
	TabOverrideFrame.ClipsDescendants = true
	TabOverrideFrame.Position = UDim2.new(0.5, 0, 0, 41)
	TabOverrideFrame.Size = UDim2.new(1, 0, 1, -86)

	UIStroke.Parent = MainFrame
	UIStroke.Transparency = (quintus.Stroke and 0) or 1

	Window:SetRender(false)

	function Window:AddTab(TabConfig)
		TabConfig = quintus:ProcessParams(TabConfig, {
			Icon = "eye", --
			Title = "Tab",
			Mode = "Full", -- "Full": , "Normal":
		})

		local Idx = tostring(math.ceil(math.random(-1000, 1000) * math.random(-1000, 1000)))
			.. TabConfig.Title
			.. TabConfig.Icon
		local Tab = {
			Signal = quintus:CreateSignal(Window:IsFirstTab()),
			Idx = Idx,
		}

		--- Button: ---
		local TabBth = Instance.new("Frame")
		local UICorner = Instance.new("UICorner")
		local Icon = Instance.new("TextLabel")
		local Label = Instance.new("TextLabel")

		TabBth.Name = quintus.RandomString()
		TabBth.Parent = ScrollingFrame
		TabBth.BackgroundColor3 = quintus.AccentColor
		TabBth.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TabBth.BorderSizePixel = 0
		TabBth.Size = UDim2.new(0, 50, 0, 37)
		TabBth.ZIndex = 6 + 100

		quintus:AddToRegisiteryColor(TabBth, "BackgroundColor3")

		UICorner.Parent = TabBth

		Icon.Name = "Icon"
		Icon.Parent = TabBth
		Icon.AnchorPoint = Vector2.new(0.5, 0.5)
		Icon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Icon.BackgroundTransparency = 1.000
		Icon.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Icon.BorderSizePixel = 0
		Icon.Position = UDim2.new(0.5, 0, 0.349999994, 0)
		Icon.Size = UDim2.new(0, 20, 0, 20)
		Icon.ZIndex = 8 + 100
		Icon.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
		Icon.TextScaled = true
		Icon.TextSize = 14.000
		Icon.TextWrapped = true

		quintus:SetIconMode(Icon, TabConfig.Icon)

		Label.Name = "Label"
		Label.Parent = TabBth
		Label.AnchorPoint = Vector2.new(0.5, 0.5)
		Label.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		Label.BackgroundTransparency = 1.000
		Label.BorderColor3 = Color3.fromRGB(0, 0, 0)
		Label.BorderSizePixel = 0
		Label.Position = UDim2.new(0.5, 0, 0.774999976, 0)
		Label.Size = UDim2.new(1, 0, 0, 10)
		Label.ZIndex = 6 + 100
		Label.Font = quintus.CurrentFont.Bd
		Label.Text = TabConfig.Title
		Label.TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text
		Label.TextSize = 11.000
		Label.TextTransparency = 0.200
		Label.Visible = quintus.ShowTabLabel
	
		quintus:AddToRegisiteryFont(Label, "Bd")

		table.insert(quintus.TabVerm, TabBth)

		-- UI --
		local TabFrame = Instance.new("Frame")
		local InerTabFrame = Instance.new("Frame")
		local ShadowFrame = Instance.new("Frame")
		local UIGradient = Instance.new("UIGradient")
		local StrokeFrame = Instance.new("Frame")
		local InerTabScrolling = Instance.new("ScrollingFrame")
		local UIListLayout = Instance.new("UIListLayout")

		TabFrame.Name = quintus.RandomString()
		TabFrame.Parent = TabOverrideFrame
		TabFrame.AnchorPoint = Vector2.new(0.5, 0.5)
		TabFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		TabFrame.BackgroundTransparency = 1.000
		TabFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		TabFrame.BorderSizePixel = 0
		TabFrame.Position = UDim2.new(255, 0, 255, 0) --UDim2.new(0.5, 0, 0.5, 0)
		TabFrame.Size = UDim2.new(1, 0, 1, 0)

		InerTabFrame.Name = "InerTabFrame"
		InerTabFrame.Parent = TabFrame
		InerTabFrame.AnchorPoint = Vector2.new(0, 0.5)
		InerTabFrame.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Second
		InerTabFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		InerTabFrame.BorderSizePixel = 0
		InerTabFrame.Position = UDim2.new(0, 0, 0.5, 0)
		InerTabFrame.Size = UDim2.new(0, 135, 1, 0)
		InerTabFrame.ZIndex = 7

		ShadowFrame.Name = "ShadowFrame"
		ShadowFrame.Parent = InerTabFrame
		ShadowFrame.AnchorPoint = Vector2.new(0, 0.5)
		ShadowFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		ShadowFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ShadowFrame.BorderSizePixel = 0
		ShadowFrame.Position = UDim2.new(0, 0, 0.5, 0)
		ShadowFrame.Size = UDim2.new(1, 15, 1, 15)
		ShadowFrame.ZIndex = 6
		ShadowFrame.Visible = false

		UIGradient.Transparency =
			NumberSequence.new({ NumberSequenceKeypoint.new(0.00, 0.00), NumberSequenceKeypoint.new(1.00, 1.00) })
		UIGradient.Parent = ShadowFrame

		StrokeFrame.Name = "StrokeFrame"
		StrokeFrame.Parent = InerTabFrame
		StrokeFrame.AnchorPoint = Vector2.new(1, 0)
		StrokeFrame.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Third
		StrokeFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		StrokeFrame.BorderSizePixel = 0
		StrokeFrame.Position = UDim2.new(1, 0, 0, 0)
		StrokeFrame.Size = UDim2.new(0, 1, 1, 0)
		StrokeFrame.ZIndex = 7
		StrokeFrame.Visible = quintus.StrokeFrame

		InerTabScrolling.Name = "InerTabScrolling"
		InerTabScrolling.Parent = InerTabFrame
		InerTabScrolling.Active = true
		InerTabScrolling.AnchorPoint = Vector2.new(0.5, 0.5)
		InerTabScrolling.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		InerTabScrolling.BackgroundTransparency = 1.000
		InerTabScrolling.BorderColor3 = Color3.fromRGB(0, 0, 0)
		InerTabScrolling.BorderSizePixel = 0
		InerTabScrolling.Position = UDim2.new(0.5, 0, 0.5, 0)
		InerTabScrolling.Size = UDim2.new(1, 0, 1, -6)
		InerTabScrolling.ZIndex = 9
		InerTabScrolling.ScrollBarThickness = 0

		UIListLayout.Parent = InerTabScrolling
		UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder

		if TabConfig.Mode == "Full" then
			InerTabFrame:Destroy()
		else
			quintus:Clean(UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(LPH_NO_VIRTUALIZE(function()
				InerTabScrolling.CanvasSize = UDim2.fromOffset(0, UIListLayout.AbsoluteContentSize.Y)
			end)))

			if Window.Size == quintus.WindowSizes.Default then
				InerTabFrame.Size = UDim2.new(0, 200, 1, 0)
			end
		end

		function Tab:GenerateScope(inner)
			local ScopeFrame = Instance.new("Frame")
			local LeftSideFrame = Instance.new("ScrollingFrame")
			local UIListLayout = Instance.new("UIListLayout")
			local RightSideFrame = Instance.new("ScrollingFrame")
			local UIListLayout_2 = Instance.new("UIListLayout")

			ScopeFrame.Name = "ScopeFrame"
			ScopeFrame.Parent = TabFrame
			ScopeFrame.AnchorPoint = Vector2.new(0, 0.5)
			ScopeFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			ScopeFrame.BackgroundTransparency = 1.000
			ScopeFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
			ScopeFrame.BorderSizePixel = 0
			ScopeFrame.ClipsDescendants = true
			ScopeFrame.Position = UDim2.new(0, 140, 0.5, 2)
			ScopeFrame.Size = UDim2.new(1, -140, 1, 0)

			--[[if Window.Size == quintus.WindowSizes.Default then
				ScopeFrame.Position = UDim2.new(0, 200, 0.5, 0)
				ScopeFrame.Size = UDim2.new(1, -200, 1, 0)
			end]]

			LeftSideFrame.Name = "LeftSideFrame"
			LeftSideFrame.Parent = ScopeFrame
			LeftSideFrame.Active = true
			LeftSideFrame.AnchorPoint = Vector2.new(0.5, 0.5)
			LeftSideFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			LeftSideFrame.BackgroundTransparency = 1.000
			LeftSideFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
			LeftSideFrame.BorderSizePixel = 0
			LeftSideFrame.ClipsDescendants = false
			LeftSideFrame.Position = UDim2.new(((inner and 0.247) or 0.255), 0, 0.5, 0)
			LeftSideFrame.Size = UDim2.new(0.5, ((inner and -2) or -8), 1, -10)
			LeftSideFrame.ZIndex = 7
			LeftSideFrame.ScrollBarThickness = 0

			UIListLayout.Parent = LeftSideFrame
			UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
			UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout.Padding = UDim.new(0, 10)

			RightSideFrame.Name = "RightSideFrame"
			RightSideFrame.Parent = ScopeFrame
			RightSideFrame.Active = true
			RightSideFrame.AnchorPoint = Vector2.new(0.5, 0.5)
			RightSideFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			RightSideFrame.BackgroundTransparency = 1.000
			RightSideFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
			RightSideFrame.BorderSizePixel = 0
			RightSideFrame.ClipsDescendants = false
			RightSideFrame.Position = UDim2.new(((inner and 0.74) or 0.745), 0, 0.5, 0)
			RightSideFrame.Size = UDim2.new(0.5, ((inner and -2) or -8), 1, -10)
			RightSideFrame.ZIndex = 7
			RightSideFrame.ScrollBarThickness = 0

			UIListLayout_2.Parent = RightSideFrame
			UIListLayout_2.HorizontalAlignment = Enum.HorizontalAlignment.Center
			UIListLayout_2.SortOrder = Enum.SortOrder.LayoutOrder
			UIListLayout_2.Padding = UDim.new(0, 10)

			quintus:Clean(UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(LPH_NO_VIRTUALIZE(function()
				LeftSideFrame.CanvasSize = UDim2.fromOffset(0, UIListLayout.AbsoluteContentSize.Y + 10)
			end)))

			quintus:Clean(UIListLayout_2:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(LPH_NO_VIRTUALIZE(function()
				RightSideFrame.CanvasSize = UDim2.fromOffset(0, UIListLayout_2.AbsoluteContentSize.Y + 10)
			end)))

			if TabConfig.Mode == "Full" then
				ScopeFrame.Position = UDim2.new(0, 0, 0.5, 4.5)
				ScopeFrame.Size = UDim2.fromScale(1, 1)
			end

			return LeftSideFrame, RightSideFrame, ScopeFrame
		end

		quintus:Clean(TabBth:GetPropertyChangedSignal("BackgroundTransparency"):Connect(LPH_NO_VIRTUALIZE(function()
			if TabBth.BackgroundTransparency > 0.9 then
				TabFrame.Visible = false
				TabFrame.Parent = nil
			else
				TabFrame.Visible = true
				TabFrame.Parent = TabOverrideFrame
			end
		end)))

		local WOW_Count = 0
		--local WOW_Reset = tick() + 5
		local WOW_Boom = false

		task.spawn(function()
			repeat
				task.wait()
				if WOW_Count > 7 then
					WOW_Boom = true
					quintus:UpdateAccentColor(quintus.Rainbow, true)
				else
					if WOW_Boom then
						WOW_Boom = false
						task.wait(0.3)
						quintus:UpdateAccentColor(quintus.AccentColor)
						task.wait(0.1)
						quintus:UpdateAccentColor(quintus.AccentColor)
						task.wait(0.1)
						quintus:UpdateAccentColor(quintus.AccentColor)
					end
				end
			until quintus == nil or quintus.Stopped
		end)

		function Tab:SetRender(value)
			if Tab.Signal:GetValue() ~= value then
				Tab.Signal:SetValue(value)
			end

			if value then
				TabFrame.Position = UDim2.new(0.5, 0, 0.5, 0)

				quintus.PlayAnimate(TabBth, quintus.SlowyTween, {
					BackgroundTransparency = 0,
				})

				quintus.PlayAnimate(Icon, quintus.ManualTween, {
					TextTransparency = 0,
					TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Third,
				})

				quintus.PlayAnimate(Icon, quintus.SlowyTween, {
					Rotation = Icon.Rotation + (360)
				})
				WOW_Count = 0--WOW_Count = WOW_Count + 1
				
				task.delay(0.3, function() Icon.Rotation = 0 end)
				--[=[task.spawn(function()
					local WOW_LastCount = WOW_Count
					task.wait(3)
					if WOW_LastCount < WOW_Count then
					else
						WOW_Count = 0
					end
					--[[if WOW_Reset < tick() then
						WOW_Reset = tick() + 5
						WOW_LastCount = WOW_Count
						task.wait(0.3)
						if WOW_LastCount < WOW_Count then
						else
							WOW_Count = 0
							WOW_LastCount = 0
						end
					end]]
				end)]=]

				quintus.PlayAnimate(Label, quintus.ManualTween, {
					TextTransparency = 0.200,
					TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Third,
				})

				if TabConfig.Mode == "Normal" then
					quintus.PlayAnimate(InerTabFrame, quintus.ManualTween, {
						BackgroundTransparency = 0,
					})

					quintus.PlayAnimate(StrokeFrame, quintus.ManualTween, {
						BackgroundTransparency = 0,
					})

					quintus.PlayAnimate(ShadowFrame, quintus.ManualTween, {
						BackgroundTransparency = 0,
					})
				end

				if Tab.InnerTab then
					for i, v in next, Tab.InnerTab do
						if Tab.CurrentInnerTab == i then
							v:SetRender(true, true)
						else
							v:SetRender(true)
						end
					end
				end
			else
				quintus.PlayAnimate(TabBth, quintus.SlowyTween, {
					BackgroundTransparency = 1,
				})

				quintus.PlayAnimate(Icon, quintus.ManualTween, {
					TextTransparency = 0.4,
					TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text,
				})

				quintus.PlayAnimate(Label, quintus.ManualTween, {
					TextTransparency = 0.5,
					TextColor3 = quintus.ThemeColor[quintus.CurrentTheme].Text,
				})

				if TabConfig.Mode == "Normal" then
					quintus.PlayAnimate(InerTabFrame, quintus.ManualTween, {
						BackgroundTransparency = 1,
					})

					quintus.PlayAnimate(StrokeFrame, quintus.ManualTween, {
						BackgroundTransparency = 1,
					})

					quintus.PlayAnimate(ShadowFrame, quintus.ManualTween, {
						BackgroundTransparency = 1,
					})
				end

				if Tab.InnerTab then
					for i, v in next, Tab.InnerTab do
						v:SetRender(false, true)
					end
				end
			end
		end

		Tab:SetRender(Window:IsFirstTab())

		table.insert(Window.TabRegistry, Tab)

		local Holder: ImageLabel = quintus:CreateInput(
			TabBth,
			LPH_NO_VIRTUALIZE(function()
				for i, v in next, Window.TabRegistry do
					if v.Idx == Idx then
						v:SetRender(true)
						Window.CurrentTab = i
					else
						v:SetRender(false)
					end
				end
			end)
		)

		--[[local MouseLeave = LPH_NO_VIRTUALIZE(function()
			quintus.PlayAnimate(Icon, quintus.ManualTween, {
				Position = UDim2.fromScale(0.5, 0.35),
			})

			quintus.PlayAnimate(Label, quintus.ManualTween, {
				Position = UDim2.fromScale(0.5, 0.775),
			})
		end)

		quintus:Clean(Holder.MouseEnter:Connect(LPH_NO_VIRTUALIZE(function()
			if not Tab.Signal:GetValue() then
				quintus.PlayAnimate(Icon, quintus.ManualTween, {
					Position = UDim2.fromScale(0.5, 0.325),
				})

				quintus.PlayAnimate(Label, quintus.ManualTween, {
					Position = UDim2.fromScale(0.5, 0.725),
				})
			else
				MouseLeave()
			end
		end)))
		quintus:Clean(Holder.MouseLeave:Connect(MouseLeave))]]

		if TabConfig.Mode == "Full" then
			local LeftSideFrame, RightSideFrame, ScopeFrame = Tab:GenerateScope()

			local Required = quintus:RegisiterTab(LeftSideFrame, RightSideFrame, Tab.Signal, ScopeFrame)

			Tab.AddSection = Required.AddSection
		else
			Tab.InnerTab = {}

			Tab.CurrentInnerTab = 1

			Tab.IsFirstInnerTab = LPH_NO_VIRTUALIZE(function(self)
				return #Tab.InnerTab == 0
			end)

			function Tab:AddInnerTab(InnerConfig)
				InnerConfig = quintus:ProcessParams(InnerConfig, {
					Title = "Inner Tab",
					Content = "Inner tab",
					Blocked = false,
				})

				local InnerTabId = tostring(math.random(-1000, 1000))
					.. InnerConfig.Title
					.. InnerConfig.Content
					.. tostring(math.random(-1000, 1000))
					.. tostring(math.random(-1000, 1000))

				local InnerTabIdx = {
					Idx = InnerTabId,
					Signal = quintus:CreateSignal(Tab.Signal:GetValue()),
					CloseSide = false,
				}

				local InTabBth = Instance.new("Frame")
				local StrokeFrame = Instance.new("Frame")
				local MainLabel = Instance.new("TextLabel")
				local DescriptionLabel = Instance.new("TextLabel")
				local UICorner = Instance.new("UICorner")

				InTabBth.Name = "InTabBth"
				InTabBth.Parent = InerTabScrolling
				InTabBth.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Second
				InTabBth.BorderColor3 = Color3.fromRGB(0, 0, 0)
				InTabBth.BorderSizePixel = 0
				InTabBth.Size = UDim2.new(1, 0, 0, 40)
				InTabBth.ZIndex = 10

				StrokeFrame.Name = "StrokeFrame"
				StrokeFrame.Parent = InTabBth
				StrokeFrame.AnchorPoint = Vector2.new(0, 0.5)
				StrokeFrame.BackgroundColor3 = quintus.AccentColor
				StrokeFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
				StrokeFrame.BorderSizePixel = 0
				StrokeFrame.Position = UDim2.new(0, 4, 0.5, 0)
				StrokeFrame.Size = UDim2.new(0, 3, 0.8, 0)
				StrokeFrame.ZIndex = 11
				StrokeFrame.Visible = not InnerConfig.Blocked

				UICorner.Parent = StrokeFrame
				UICorner.CornerRadius = UDim.new(1, 0)

				quintus:AddToRegisiteryColor(StrokeFrame, "BackgroundColor3")

				MainLabel.Name = "MainLabel"
				MainLabel.Parent = InTabBth
				MainLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				MainLabel.BackgroundTransparency = 1.000
				MainLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
				MainLabel.BorderSizePixel = 0
				MainLabel.Position = UDim2.new(0, 7, 0.18, 0)
				MainLabel.Size = UDim2.new(1, -5, 0, 15)
				MainLabel.ZIndex = 12
				MainLabel.Font = quintus.CurrentFont.Bd
				MainLabel.Text = InnerConfig.Title
				MainLabel.TextColor3 = (InnerConfig.Blocked and Color3.fromRGB(255, 74, 74)) or quintus.ThemeColor[quintus.CurrentTheme].Text
				MainLabel.TextSize = 12.000
				MainLabel.TextTransparency = 0.200
				MainLabel.TextXAlignment = Enum.TextXAlignment.Left
	
				quintus:AddToRegisiteryFont(MainLabel, "Bd")

				DescriptionLabel.Name = "DescriptionLabel"
				DescriptionLabel.Parent = InTabBth
				DescriptionLabel.AnchorPoint = Vector2.new(0, 1)
				DescriptionLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
				DescriptionLabel.BackgroundTransparency = 1.000
				DescriptionLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
				DescriptionLabel.BorderSizePixel = 0
				DescriptionLabel.Position = UDim2.new(0, 7, 1, -10)
				DescriptionLabel.Size = UDim2.new(1, -5, 0, 7)
				DescriptionLabel.ZIndex = 12
				DescriptionLabel.Font = quintus.CurrentFont.Bd
				DescriptionLabel.Text = InnerConfig.Content
				DescriptionLabel.TextColor3 = (InnerConfig.Blocked and Color3.fromRGB(255, 74, 74)) or quintus.ThemeColor[quintus.CurrentTheme].Text
				DescriptionLabel.TextSize = 10.000
				DescriptionLabel.TextTransparency = 0.500
				DescriptionLabel.TextXAlignment = Enum.TextXAlignment.Left
	
				quintus:AddToRegisiteryFont(DescriptionLabel, "Bd")

				if InnerConfig.Blocked then
					quintus.PlayAnimate(InTabBth, quintus.ManualTween, {
						BackgroundTransparency = 1,
					})

					quintus.PlayAnimate(DescriptionLabel, quintus.SlowyTween, {
						TextTransparency = 0.8,
						Position = UDim2.new(0, 5, 1, -10),
					})

					quintus.PlayAnimate(MainLabel, quintus.SlowyTween, {
						TextTransparency = 0.6,
						Position = UDim2.new(0, 5, 0.18, 0),
					})

					return {}
				end

				local LeftSideFrame, RightSideFrame, ScopeFrame = Tab:GenerateScope(true)

				local Required = quintus:RegisiterTab(LeftSideFrame, RightSideFrame, InnerTabIdx.Signal, ScopeFrame)

				quintus:Clean(StrokeFrame:GetPropertyChangedSignal("BackgroundTransparency"):Connect(LPH_NO_VIRTUALIZE(function()
					if StrokeFrame.BackgroundTransparency > 0.9 then
						ScopeFrame.Visible = false
						ScopeFrame.Parent = nil
					else
						ScopeFrame.Visible = true
						ScopeFrame.Parent = TabFrame
					end
				end)))

				InnerTabIdx.SetValue = LPH_NO_VIRTUALIZE(function(self, Value)
					InnerTabIdx.Signal:SetValue(Value)

					if Value then
						StrokeFrame.BackgroundTransparency = 0
						quintus.PlayAnimate(StrokeFrame, quintus.ManualTween, {
							Size = UDim2.new(0, 3, 0.8, 0)
						})

						quintus.PlayAnimate(InTabBth, quintus.ManualTween, {
							BackgroundTransparency = 0,
						})

						quintus.PlayAnimate(DescriptionLabel, quintus.SlowyTween, {
							TextTransparency = 0.4,
							Position = UDim2.new(0, 12, 1, -10),
						})

						quintus.PlayAnimate(MainLabel, quintus.SlowyTween, {
							TextTransparency = 0,
							Position = UDim2.new(0, 12, 0.18, 0),
						})
					else
						quintus.PlayAnimate(StrokeFrame, quintus.ManualTween, {
							BackgroundTransparency = 1,
							Size = UDim2.new(0, 3, 0, 0)
						})


						quintus.PlayAnimate(InTabBth, quintus.ManualTween, {
							BackgroundTransparency = 1,
						})

						quintus.PlayAnimate(DescriptionLabel, quintus.SlowyTween, {
							TextTransparency = 0.8,
							Position = UDim2.new(0, 5, 1, -10),
						})

						quintus.PlayAnimate(MainLabel, quintus.SlowyTween, {
							TextTransparency = 0.6,
							Position = UDim2.new(0, 5, 0.18, 0),
						})
					end
				end)

				InnerTabIdx.SetRender = LPH_NO_VIRTUALIZE(function(self, Idx, Force)
					if Idx then
						if Force then
							InnerTabIdx.Signal:SetValue(Idx)
						end

						InnerTabIdx:SetValue(InnerTabIdx.Signal:GetValue())
					else
						quintus.PlayAnimate(StrokeFrame, quintus.ManualTween, {
							BackgroundTransparency = 1,
						})

						quintus.PlayAnimate(InTabBth, quintus.ManualTween, {
							BackgroundTransparency = 1,
						})

						quintus.PlayAnimate(DescriptionLabel, quintus.ManualTween, {
							TextTransparency = 1,
						})

						quintus.PlayAnimate(MainLabel, quintus.ManualTween, {
							TextTransparency = 1,
						})

						InnerTabIdx.Signal:SetValue(false)
					end
				end)

				InnerTabIdx:SetValue(Tab:IsFirstInnerTab())
				InnerTabIdx:SetRender(Tab.Signal:GetValue())
				InnerTabIdx.CloseSide = Tab.Signal:GetValue()

				table.insert(Tab.InnerTab, InnerTabIdx)

				local InputHolder = quintus:CreateInput(
					InTabBth,
					LPH_NO_VIRTUALIZE(function()
						for i, v in next, Tab.InnerTab do
							if v.Idx == InnerTabId then
								v:SetValue(true)
								Tab.CurrentInnerTab = i
							else
								v:SetValue(false)
							end
						end
					end)
				)

				InnerTabIdx.AddSection = Required.AddSection

				return InnerTabIdx
			end
		end

		return Tab
	end

	do
		local profile = Window:AddTab({
			Icon = "circle-person-bold",
			Title = "Profile",
			Mode = "Full",
		})

		local imageSection = profile:AddSection({
			Title = "Profile",
			Position = "Left",
		})

		local infoSection = profile:AddSection({
			Title = "Infomation",
			Position = "Right",
		})

		local srcSection = profile:AddSection({
			Title = "License",
			Position = "Right",
		})

		imageSection:AddImage("rbxthumb://type=AvatarHeadShot&id=".. tostring(LocalPlayer.UserId) .."&w=150&h=150");
		local nameInfo = imageSection:AddLabel((function()
			if string.len(LocalPlayer.DisplayName) == 3 then
				return ""
			else
				return string.sub(LocalPlayer.DisplayName, 1, 3) 
			end
		end)().. (function()
			local sensor = ""
			for i=1, string.len(LocalPlayer.DisplayName) - 3 do
				sensor = sensor .. "*"
			end;if string.len(sensor) == 0 then return "***" else return sensor end
		end)() .. '\n(@' .. (function()
			local sensor = ""
			for i=1, string.len(LocalPlayer.Name) do
				sensor = sensor .. "*"
			end;return sensor
		end)() .. ")", true);

		nameInfo.Interact.MouseButton1Down:connect(function()
			nameInfo:SetText(LocalPlayer.DisplayName .. '\n(@' .. LocalPlayer.Name .. ')')
		end)

		nameInfo.Interact.MouseButton1Up:connect(function()
			nameInfo:SetText((function()
				if string.len(LocalPlayer.DisplayName) == 3 then
					return ""
				else
					return string.sub(LocalPlayer.DisplayName, 1, 3) 
				end
			end)().. (function()
				local sensor = ""
				for i=1, string.len(LocalPlayer.DisplayName) - 3 do
					sensor = sensor .. "*"
				end;if string.len(sensor) == 0 then return "***" else return sensor end
			end)() .. '\n(@' .. (function()
				local sensor = ""
				for i=1, string.len(LocalPlayer.Name) do
					sensor = sensor .. "*"
				end;return sensor
			end)() .. ")")
		end)

		infoSection:AddLabel("Key: " .. (getgenv().script_key or "(.Not Found)"))
		srcSection:AddLabel("This product was made by Alchemy Team\nModification of the script, including attempting to bypass or crack the script for any reason is not allowed.\n\nCopyright © 2023-2026 Alchemy Hub. All rights reserved.", true)
		srcSection:AddLabel("(Quintus: " .. i__version .. ")", true)
	end

	do
		local games = Window:AddTab({
			Icon = "controller-bold",
			Title = "Game",
			Mode = "Full",
		})

		local gameSection = games:AddSection({
			Title = "Game Infomation",
			Position = "Left",
		})

		local serverSection = games:AddSection({
			Title = "Server",
			Position = "Right",
		})

		local getGameIcon = function(gameId, link)
			local id = tostring(gameId) .. ".png"
			if not isfolder("alchemy") then
				makefolder("alchemy")
			end

			if not isfolder("alchemy/gameicons") then
				makefolder("alchemy/gameicons")
			end

			if isfile("alchemy/gameicons/" .. id) then
				return getcustomasset("alchemy/gameicons/" .. id)
			else
				writefile(
					"alchemy/gameicons/" .. id,
					game:HttpGet(link)
				)
				return getcustomasset("alchemy/gameicons/" .. id)
			end
		end

		task.spawn(function()
			gameSection:AddImage("rbxthumb://type=GameIcon&id=" .. tostring(game.GameId) .. "&w=150&h=150")
			--[[local imageGame = request({Url = "https://thumbnails.roblox.com/v1/games/icons?universeIds=".. game.GameId.."&size=512x512&format=Png", Method = 'GET'})
			local imageFile = nil
			
			if imageGame.Success and imageGame.Body then
				local body = HttpService:JSONDecode(imageGame.Body)
				if body.data[1] then
					local imageUrl = body.data[1].imageUrl
					if imageUrl then imageFile = getGameIcon(game.GameId, imageUrl) end
				end
			end

			if imageFile then
				gameSection:AddImage(imageFile)
			end]]

			
			local infoGame = request({Url = "https://games.roblox.com/v1/games?universeIds=" .. game.GameId, Method = 'GET'})
			local gameName, author = nil, nil
			
			if infoGame.Success and infoGame.Body then
				local body = HttpService:JSONDecode(infoGame.Body)
				if body.data[1] then
					local game1Name = body.data[1].name
					local game1author = body.data[1].creator.name
					if game1Name then gameName = game1Name end
					if game1author then author = game1author end
				end
			end

			if gameName and author then
				gameSection:AddLabel(gameName .. "\n(By: " .. author .. ")\n(ID: " .. tostring(game.GameId) .. ")\n#v-" .. tostring(game.PlaceVersion) , true)
			end
		end)

		local hopServer = function(sort)
			local servers = {}
			local req = request({Url = string.format('https://games.roblox.com/v1/games/%d/servers/Public?sortOrder='.. sort ..'&limit=100&excludeFullGames=true', game.PlaceId)})
			local body = HttpService:JSONDecode(req.Body)

			if body and body.data then
				for i,v in next, body.data do
					if type(v) == 'table' and tonumber(v.playing) and tonumber(v.maxPlayers) and v.playing < v.maxPlayers and v.id ~= game.JobId then
						task.wait(0.4)
						GlobalNotify.new({
							Icon = "flag-bold",
							Title = "Request Join Server",
							Description = string.format('Server ID: %s\nMax Players: %d\nActive Players: %d\nServer FPS: %d\nServer Ping: %d',v.id,v.maxPlayers,v.playing,v.fps,v.ping),
							Duration = 5,
						})

						xpcall(function()
							TeleportService:TeleportToPlaceInstance(game.PlaceId, v.id, LocalPlayer)
						end, warn)
					end
				end
			end
		end

		quintus.AddGlobalFlags(serverSection:AddButton("Hop Server (New Server)", function()
			hopServer('Asc')
		end, true))

		quintus.AddGlobalFlags(serverSection:AddButton("Hop Server (Old Server)", function()
			hopServer('Desc')
		end, true))

		quintus.AddGlobalFlags(serverSection:AddButton("Rejoin Server", function()
			TeleportService:Teleport(game.PlaceId, LocalPlayer)
		end, true))

		local b = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
		local function Encode(Data)
			return "alchemy@".. ((Data:gsub(".", function(x)
				local r, b = "", x:byte()
				for i = 8, 1, -1 do
					r = r .. (b % 2 ^ i - b % 2 ^ (i - 1) > 0 and "1" or "0")
				end
				return r
			end) .. "0000"):gsub("%d%d%d?%d?%d?%d?", function(x)
				if #x < 6 then
					return ""
				end
				local c = 0
				for i = 1, 6 do
					c = c + (x:sub(i, i) == "1" and 2 ^ (6 - i) or 0)
				end
				return b:sub(c + 1, c + 1)
			end) .. ({"", "==", "="})[#Data % 3 + 1])
		end
		
		local function Decode(Data)
			Data = Data:gsub("alchemy@", ""):gsub("[^" .. b .. "=]", "")
			return (Data:gsub(".", function(x)
				if x == "=" then
					return ""
				end
				local r, f = "", (b:find(x) - 1)
				for i = 6, 1, -1 do
					r = r .. (f % 2 ^ i - f % 2 ^ (i - 1) > 0 and "1" or "0")
				end
				return r
			end):gsub("%d%d%d?%d?%d?%d?%d?%d?", function(x)
				if #x ~= 8 then
					return ""
				end
				local c = 0
				for i = 1, 8 do
					c = c + (x:sub(i, i) == "1" and 2 ^ (8 - i) or 0)
				end
				return string.char(c)
			end))
		end
		
		local JobId = ""
		quintus.AddGlobalFlags(serverSection:AddTextbox(nil, {
			Title = "JobId",
			Placeholder = "Paste JobId here...",
			Numeric = false,
			Callback = function(val)
				JobId = val;
			end
		}))
		
		quintus.AddGlobalFlags(serverSection:AddButton("Join Server JobId", function()
			pcall(function(...)
				TeleportService:TeleportToPlaceInstance(game.PlaceId, JobId:find("alchemy") and Decode(JobId) or JobId, LocalPlayer)
			end)
		end, true))
		
		quintus.AddGlobalFlags(serverSection:AddButton("Copy JobId", function()
			setclipboard(Encode(game.JobId))
		end, true))
	end

	function Window:ToggleRender()
		Window.Status = not Window.Status
		Window:SetRender(Window.Status)
	end

	task.delay(
		0.125,
		LPH_NO_VIRTUALIZE(function()
			if Config.WaitForLoad then return end
			MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
			Window:SetRender(true)
		end)
	)

	function Window:ForceLoad()
		MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
		Window:SetRender(true)
	end

	quintus:Clean(UserInputService.InputBegan:Connect(LPH_NO_VIRTUALIZE(function(Input, ProcessEvent)
		if not ProcessEvent then
			if Input.KeyCode == quintus.Keybind or Input.KeyCode.Name == quintus.Keybind then
				Window:ToggleRender()
			end
		end
	end)))

	if quintus.IsMobile then
		
		--[[local MobileBthFrame = Instance.new("Frame")
		local UIStroke = Instance.new("UIStroke")
		local UICorner = Instance.new("UICorner")
		local ImageLabel = Instance.new("ImageLabel")

		MobileBthFrame.Name = "MobileBthFrame"
		MobileBthFrame.Parent = quintus.ScreenGui
		MobileBthFrame.AnchorPoint = Vector2.new(1, 1)
		MobileBthFrame.BackgroundColor3 = quintus.ThemeColor[quintus.CurrentTheme].Second
		MobileBthFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
		MobileBthFrame.BorderSizePixel = 0
		MobileBthFrame.Position = UDim2.new(1, -5, 1, -5)
		MobileBthFrame.Size = UDim2.new(0, 40, 0, 25)
		MobileBthFrame.ZIndex = 88

		UIStroke.Color = quintus.ThemeColor[quintus.CurrentTheme].Third
		UIStroke.Parent = MobileBthFrame
		UIStroke.Transparency = (quintus.Stroke and 0) or 1

		UICorner.Parent = MobileBthFrame

		ImageLabel.Parent = MobileBthFrame
		ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
		ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		ImageLabel.BackgroundTransparency = 1.000
		ImageLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
		ImageLabel.BorderSizePixel = 0
		ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
		ImageLabel.Size = UDim2.new(0.699999988, 0, 0.699999988, 0)
		ImageLabel.ZIndex = 89
		ImageLabel.Image = "rbxasset://textures/ui/dialog_tail@2x.png"
		ImageLabel.ScaleType = Enum.ScaleType.Fit]]

		quintus:CreateInput(
			GlobalWatermark.Frame,
			LPH_NO_VIRTUALIZE(function()
				Window:ToggleRender()

				--ImageLabel.Rotation = (Window.Status and 0) or 180
			end),
			true
		)
	end

	return Window
end

local Encryption = {}

function Encryption.new(data: string)
	local bytes = {}
	local encrypt_seed = ((#data + 3782) % 111) + 1

	string.gsub(
		data,
		".",
		LPH_NO_VIRTUALIZE(function(dt)
			table.insert(bytes, tostring(dt:byte() + encrypt_seed))
		end)
	)

	return "{" .. tostring(encrypt_seed + 2367) .. "}?" .. table.concat(bytes, "?")
end

function Encryption.reverse(data: string)
	local main_data = string.split(data, "?")
	local seed_str = main_data[1]:gsub("{", ""):gsub("}", "")
	local seed = tonumber(seed_str)

	local ks = {}
	local real_seed = seed - 2367

	for i, v in next, main_data do
		if i > 1 then
			local fake_byte = tonumber(v)
			table.insert(ks, string.char(fake_byte - real_seed))
		end
	end

	return table.concat(ks)
end

local b = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/" -- You will need this for encoding/decoding
-- encoding
quintus.Base64Encode = LPH_NO_VIRTUALIZE(function(data)
	return (
		(data:gsub(".", function(x)
			local r, b = "", x:byte()
			for i = 8, 1, -1 do
				r = r .. (b % 2 ^ i - b % 2 ^ (i - 1) > 0 and "1" or "0")
			end
			return r
		end) .. "0000"):gsub("%d%d%d?%d?%d?%d?", function(x)
			if #x < 6 then
				return ""
			end
			local c = 0
			for i = 1, 6 do
				c = c + (x:sub(i, i) == "1" and 2 ^ (6 - i) or 0)
			end
			return b:sub(c + 1, c + 1)
		end) .. ({ "", "==", "=" })[#data % 3 + 1]
	)
end)

-- decoding
quintus.Base64Decode = LPH_NO_VIRTUALIZE(function(data)
	data = string.gsub(data, "[^" .. b .. "=]", "")
	return (
		data:gsub(".", function(x)
			if x == "=" then
				return ""
			end
			local r, f = "", (b:find(x) - 1)
			for i = 6, 1, -1 do
				r = r .. (f % 2 ^ i - f % 2 ^ (i - 1) > 0 and "1" or "0")
			end
			return r
		end):gsub("%d%d%d?%d?%d?%d?%d?%d?", function(x)
			if #x ~= 8 then
				return ""
			end
			local c = 0
			for i = 1, 8 do
				c = c + (x:sub(i, i) == "1" and 2 ^ (8 - i) or 0)
			end
			return string.char(c)
		end)
	)
end)

function quintus:CreateConfig(Section, Directory: string, AutoSave: boolean, ForceConfig: string)
	local Configuration = {}

	if ForceConfig then
		function Configuration:Load(Data: string)
			local htp = HttpService:JSONDecode(Data)

			for i, v in next, htp do
				if quintus.Flags[i] then
					task.spawn(LPH_NO_VIRTUALIZE(function()
						quintus.Flags[i]:SetValue(v)
					end))
				end
			end

			GlobalNotify.new({
				Icon = "cloud-arrow-down-bold",
				Title = "Loaded Force Config!",
				Description = "Your force config has been loaded!",
				Duration = 12,
			})
		end

		Section:AddLabel("You're using force config,\nrejoin to use normal config.", true)
		task.spawn(function()
			Configuration:Load(ForceConfig)
		end)
		
		return Configuration
	end

	local mainFolder = "alchemy"
	if not isfolder(mainFolder) then
		makefolder(mainFolder)
	end

	local Directory = mainFolder .. "/" .. Directory

	if not isfolder(Directory) then
		makefolder(Directory)
	end

	local last_conf_name = "__last_config_do_not_edit__.bin"

	if not isfile(Directory .. "/" .. last_conf_name) then
		writefile(Directory .. "/" .. last_conf_name, "nil")
	end

	function Configuration:GetData(save_performance)
		local flag = {}

		for FlagIdx, Element in next, quintus.Flags do
			if Element.GetValue then
				if save_performance then
					task.wait()
				end

				local val = Element:GetValue()

				if typeof(val) == "Color3" then
					table.insert(flag, {
						Idx = FlagIdx,
						Value = "#" .. val:ToHex(),
					})
				else
					table.insert(flag, {
						Idx = FlagIdx,
						Value = val,
					})
				end
			end
		end

		return quintus.Base64Encode(Encryption.new(HttpService:JSONEncode(flag)))
	end

	Configuration.BeautifyJSON = function(data, indentLevel)
		indentLevel = indentLevel or 0
		local spaces = string.rep("  ", indentLevel)
		local nextSpaces = string.rep("  ", indentLevel + 1)
		
		if type(data) == "table" then
			local isArray = false
			local count = 0
			for k, v in pairs(data) do
				count = count + 1
				if k == count then
					isArray = true
				else
					isArray = false
					break
				end
			end

			local result = {}
			if isArray then
				table.insert(result, "[\n")
				for i, v in ipairs(data) do
					table.insert(result, nextSpaces .. Configuration.BeautifyJSON(v, indentLevel + 1))
					if i < #data then
						table.insert(result, ",\n")
					else
						table.insert(result, "\n")
					end
				end
				table.insert(result, spaces .. "]")
			else
				table.insert(result, "{\n")
				local keys = {}
				for k in pairs(data) do
					table.insert(keys, k)
				end
				table.sort(keys) -- Optional: Sort keys alphabetically

				for i, k in ipairs(keys) do
					local v = data[k]
					table.insert(result, string.format('%s"%s": %s', nextSpaces, tostring(k), Configuration.BeautifyJSON(v, indentLevel + 1)))
					if i < #keys then
						table.insert(result, ",\n")
					else
						table.insert(result, "\n")
					end
				end
				table.insert(result, spaces .. "}")
			end
			return table.concat(result)
			
		elseif type(data) == "string" then
			return string.format('"%s"', HttpService:JSONEncode(data):sub(2, -2))
		elseif type(data) == "number" or type(data) == "boolean" then
			return tostring(data)
		else
			return "null"
		end
	end
	
	function Configuration:GetRawData(isTable, save_performance)
		local flag = {}

		for FlagIdx, Element in next, quintus.Flags do
			if Element.GetValue then
				if save_performance then
					task.wait()
				end

				local val = Element:GetValue()

				if not(typeof(val) == "Color3" or typeof(val) == "EnumItem" or string.find(FlagIdx, "SERVER_")) then
					flag[FlagIdx] = val
				end
			end
		end

		if isTable then return quintus.TableToString(flag) end
		return Configuration.BeautifyJSON(flag)
	end

	function Configuration:Load(Data: string)
		local decoded = quintus.Base64Decode(Data)
		local reversed = Encryption.reverse(decoded)
		local htp = HttpService:JSONDecode(reversed)

		for i, v in next, htp do
			if quintus.Flags[v.Idx] then
				task.spawn(LPH_NO_VIRTUALIZE(function()
					quintus.Flags[v.Idx]:SetValue(v.Value)
				end))
			end
		end
	end

	Configuration.GetConfigs = LPH_NO_VIRTUALIZE(function(self)
		local names = {}

		for i, v in next, listfiles(Directory) do
			local Name = string.sub(v, #Directory + 2)

			if Name ~= last_conf_name then
				table.insert(names, Name)
			end
		end

		return names
	end)

	Configuration.ReadConfig = LPH_NO_VIRTUALIZE(function(self, name)
		return readfile(Directory .. "/" .. name)
	end)

	local ConfigName, ConfigSelected

	local last_config_name = isfile(Directory .. "/" .. last_conf_name) and readfile(Directory .. "/" .. last_conf_name)

	if not last_config_name or last_config_name ~= "nil" then
		ConfigSelected = tostring(last_config_name)

		pcall(function()
			if ConfigSelected and ConfigSelected:byte() then
				local data = readfile(Directory .. "/" .. ConfigSelected)

				Configuration:Load(data)
			end
		end)
	elseif last_config_name == "nil" then
		ConfigSelected = "Default"

		writefile(Directory .. "/" .. last_conf_name, tostring(ConfigSelected))
	end

	local DropdownList = Section:AddDropdown(nil, {
		Title = "Configs List",
		Values = Configuration.GetConfigs(),
		Default = ConfigSelected,
		Multi = false,
		AutoUpdate = true,
		Callback = LPH_NO_VIRTUALIZE(function(v)
			ConfigSelected = v
			writefile(Directory .. "/" .. last_conf_name, tostring(v))
			
			if ConfigSelected and ConfigSelected:byte() then
				local data = readfile(Directory .. "/" .. ConfigSelected)

				Configuration:Load(data)
			end
			
		end),
	});quintus.AddGlobalFlags(DropdownList)

	--[[Section:AddButton(
		"Load",
		LPH_NO_VIRTUALIZE(function()
			if ConfigSelected and ConfigSelected:byte() then
				local data = readfile(Directory .. "/" .. ConfigSelected)

				Configuration:Load(data)
			end
		end)
	)]]

	if AutoSave then
		task.spawn(LPH_NO_VIRTUALIZE(function()
			local Cooldown = os.clock()
			repeat
				task.wait()
				if os.clock() - Cooldown > 5 then
					local data = Configuration:GetData()

					writefile(Directory .. "/" .. tostring(ConfigSelected), data)
					Cooldown = os.clock()
				end
			until quintus == nil or quintus.Stopped
		end))

		--[[if not getcallbackvalue(game, "OnClose") then
			game.OnClose = function()
				local data = Configuration:GetData()
				writefile(Directory .. "/" .. tostring(ConfigSelected), data)
			end
		end]]

		quintus:Clean(LocalPlayer.OnTeleport:Connect(function(State)
			if State == Enum.TeleportState.Started then
				local data = Configuration:GetData()
				writefile(Directory .. "/" .. tostring(ConfigSelected), data)
			end
		end))
	else
		Section:AddButton(
			"Save",
			LPH_NO_VIRTUALIZE(function()
				if ConfigSelected and ConfigSelected:byte() then
					local data = Configuration:GetData()

					writefile(Directory .. "/" .. tostring(ConfigSelected), data)
					GlobalNotify.new({
						Icon = "cloud-arrow-down-bold",
						Title = "File saved!",
						Description = "Your config has been saved to \"" .. tostring(ConfigSelected) .. "\"",
						Duration = 6,
					})
				end
			end), true
		)
	end

	local txtbox = Section:AddTextbox(nil, {
		Title = "Config",
		Placeholder = "Config Name ...",
		Callback = LPH_NO_VIRTUALIZE(function(v)
			ConfigName = v
		end),
	});quintus.AddGlobalFlags(txtbox)

	quintus.AddGlobalFlags(Section:AddButton(
		"Create",
		LPH_NO_VIRTUALIZE(function()
			local data = Configuration:GetData()

			if ConfigName and ConfigName:byte() then
				writefile(Directory .. "/" .. ConfigName, data)

				GlobalNotify.new({
					Icon = "floppy-disk-bold",
					Title = "File created!",
					Description = "Your config has been created to \"" .. tostring(ConfigName) .. "\"",
					Duration = 6,
				})
			end

			txtbox:SetValue("")

			pcall(function()
				DropdownList:SetValues(Configuration.GetConfigs())
			end)
		end), true
	))

	task.defer(LPH_NO_VIRTUALIZE(function()
		while true do
			task.wait(5)
			DropdownList:SetValues(Configuration.GetConfigs())
		end
	end))

	quintus.AddGlobalFlags(Section:AddButton(
		"Reset/Delete Workspace",
		LPH_NO_VIRTUALIZE(function()
			if isfolder("alchemy") then
				delfolder("alchemy")
			end

            errorMessage("Alchemy", "<b>(RESET WORKSPACE)</b>\nWe have deleted the Workspace.\nPlease rejoin to continue using the script.\n<i>#successful</i>")
		end), true
	))

	quintus.AddGlobalFlags(Section:AddButton(
		"Copy Force Config",
		LPH_NO_VIRTUALIZE(function()
			local rawData = Configuration:GetRawData(true)
			if not(rawData) then return end
			local fulldata = "force_config = " .. rawData .. "; -- PUT IT BEFORE LOADSTRING"
			pcall(setclipboard, fulldata)
			GlobalNotify.new({
				Icon = "floppy-disk-bold",
				Title = "Force Config copied!",
				Description = "Your force config has been copied to your clipboard",
				Duration = 6,
			})
		end), true
	))

	--[[Section:AddButton(
		"Copy Force Config (JSON)",
		LPH_NO_VIRTUALIZE(function()
			local rawData = Configuration:GetRawData()
			if not(rawData) then return end
			local fulldata = "force_config = [=[\n\n" .. rawData .. "\n\n]=]; -- PUT IT BEFORE LOADSTRING"
			pcall(setclipboard, fulldata)
			GlobalNotify.new({
				Icon = "floppy-disk-bold",
				Title = "Force Config copied!",
				Description = "Your force config has been copied to your clipboard",
				Duration = 6,
			})
		end)
	)]]

	return Configuration
end

function quintus:LanguageSetting(Section, Languages, GameName)
	local mainFolder = "alchemy"
	if not isfolder(mainFolder) then
		makefolder(mainFolder)
	end

	if not isfile(mainFolder .. "/language.txt") then
		writefile(mainFolder .. "/language.txt", quintus.Language)
	end

	local SavedLanguageData = LPH_NO_VIRTUALIZE(function(data)
		writefile(mainFolder .. "/language.txt", data)
	end)

	local drop = Section:AddDropdown(nil, {
		Title = "Select Language",
		Values = Languages,
		Default = quintus.Language,
		Multi = false,
		Callback = LPH_NO_VIRTUALIZE(function(v)
			quintus.Language = v
			pcall(function() quintus:UpdateLanguage(GameName) end)
			pcall(function() quintus:UpdateLanguageGlobal() end)
			
			SavedLanguageData(v)
		end),
	});quintus.AddGlobalFlags(drop)
	
	drop:SetValue(readfile(mainFolder .. "/language.txt"))
end

function quintus:BackgroundSetting(Section, Languages, GameName)
	local mainFolder = "alchemy"
	if not isfolder(mainFolder) then
		makefolder(mainFolder)
	end

	if not isfile(mainFolder .. "/bg-opacity.txt") then
		writefile(mainFolder .. "/bg-opacity.txt", tostring(quintus.BackgroundOpacity * 100))
	end

	if not isfile(mainFolder .. "/bg-visible.txt") then
		writefile(mainFolder .. "/bg-visible.txt", tostring(quintus.BackgroundVisible))
	end

	local SavedBgData = LPH_NO_VIRTUALIZE(function(types, data)
		if types == "opacity" then
			writefile(mainFolder .. "/bg-opacity.txt", data)
		else
			writefile(mainFolder .. "/bg-visible.txt", data)
		end
	end)

	local current = {
		opacity  = tonumber(readfile(mainFolder .. "/bg-opacity.txt")),
		visible = loadstring("return " .. readfile(mainFolder .. "/bg-visible.txt"))(),
	}

    local FullCallback = LPH_NO_VIRTUALIZE(function(val, force)
		if typeof(val) == "number" then
			SavedBgData("opacity", tostring(val))

			local real_val = tonumber(val) / 100
			quintus.BackgroundOpacity = real_val
			quintus.BackgroundImage.ImageTransparency = quintus.BackgroundOpacity
		else 
			SavedBgData("visible", tostring(val))

			quintus.BackgroundVisible = val

			if isfile(mainFolder .. "/BACKGROUND_IMAGE_YOU_CAN_REPLACE_HERE.png") then
				quintus.BackgroundImage.Visible = quintus.BackgroundVisible
				pcall(function() quintus.BackgroundImage.Image = getcustomasset(mainFolder .. "/BACKGROUND_IMAGE_YOU_CAN_REPLACE_HERE.png") end)
			else
				quintus.BackgroundImage.Visible = false
			end
		end
	end)
	
	quintus.AddGlobalFlags(Section:AddToggle(nil,{
		Title = "Enable Background",
		Default = current.visible,
		Callback = FullCallback;
	}))

	quintus.AddGlobalFlags(Section:AddTextbox(nil,{
		Title = "Background URL",
		---Default = "Hello, World",
		Placeholder = "https://... (.png/.jpg)",
		Numeric = false,
		Callback = function(val)
			quintus.BackgroundID = val
			writefile(mainFolder .. "/BACKGROUND_IMAGE_YOU_CAN_REPLACE_HERE.png", game:HttpGet(val))
			FullCallback(quintus.BackgroundVisible)
		end
	}))

	--[[quintus.AddGlobalFlags(Section:AddSlider(nil, {
        Title = "Background Opacity",
        Min = 1,
        Max = 100,
        Default = current.opacity,
        Rounding = 0,
        Type = "%",
		Callback = FullCallback;
    }))]]
	
    pcall(function()
        for i, value in pairs(current) do
            FullCallback(value)
        end
    end)
end

function quintus:CreateUiSetting(Section)
	local mainFolder = "alchemy"
	if not isfolder(mainFolder) then
		makefolder(mainFolder)
	end
	
	local ParseColor = LPH_NO_VIRTUALIZE(function(val)
		if not val then
			return quintus.ThemeColor[quintus.CurrentTheme].Text
		end

		if typeof(val) == "Color3" then
			return val
		end

		if typeof(val) == "string" then
			local stat, hex = pcall(Color3.fromHex, val)

			if stat then
				return hex
			end
		end

		return quintus.ThemeColor[quintus.CurrentTheme].Text
	end)

	local HexColor = LPH_NO_VIRTUALIZE(function(val)
		if not val then
			return "#ffffff"
		end

		if typeof(val) == "Color3" then
			return "#" .. val:ToHex()
		end

		if typeof(val) == "string" then
			return val
		end

		return "#ffffff"
	end)

	local stringKey = LPH_NO_VIRTUALIZE(function(value)
		if not value then
			return "None"
		end

		return (typeof(value) == "EnumItem" and value.Name) or tostring(value)
	end)

	if not isfile(mainFolder .. "/accentcolor.txt") then
		writefile(mainFolder .. "/accentcolor.txt", HexColor(quintus.AccentColor))
	end

	if not isfile(mainFolder .. "/keyswitch.txt") then
		writefile(mainFolder .. "/keyswitch.txt", 'Insert')
	end

	if not isfile(mainFolder .. "/uisize.txt") then
		writefile(mainFolder .. "/uisize.txt", '1')
	end

	if not isfile(mainFolder .. "/reducedmotion.txt") then
		writefile(mainFolder .. "/reducedmotion.txt", 'false')
	end

	if not isfile(mainFolder .. "/showtablabel.txt") then
		writefile(mainFolder .. "/showtablabel.txt", 'false')
	end

	if not isfile(mainFolder .. "/hidewatermark.txt") then
		writefile(mainFolder .. "/hidewatermark.txt", 'false')
	end

	if not isfile(mainFolder .. "/font.txt") then
		writefile(mainFolder .. "/font.txt", 'font_Gotham')
	end

	local SavedUiData = LPH_NO_VIRTUALIZE(function(types, data)
		if types == "key" then
			writefile(mainFolder .. "/keyswitch.txt", stringKey(data))
		elseif types == "size" then
			writefile(mainFolder .. "/uisize.txt", tostring(data))
		elseif types == "motion" then
			writefile(mainFolder .. "/reducedmotion.txt", tostring(data))
		elseif types == "tablabel" then
			writefile(mainFolder .. "/showtablabel.txt", tostring(data))
		elseif types == "watermark" then
			writefile(mainFolder .. "/hidewatermark.txt", tostring(data))
		elseif types == "font" then
			writefile(mainFolder .. "/font.txt", tostring(data))
		else
			writefile(mainFolder .. "/accentcolor.txt", HexColor(data))
		end
	end)

	local current = {
		key = readfile(mainFolder .. "/keyswitch.txt"),
		color = ParseColor(readfile(mainFolder .. "/accentcolor.txt")),
		size = tonumber(readfile(mainFolder .. "/uisize.txt")),
		motion = loadstring("return " .. readfile(mainFolder .. "/reducedmotion.txt"))(),
		tablabel = loadstring("return " .. readfile(mainFolder .. "/showtablabel.txt"))(),
		watermark = loadstring("return " .. readfile(mainFolder .. "/hidewatermark.txt"))(),
		font = string.gsub(readfile(mainFolder .. "/font.txt"), "font_", ""),
	}

    local FullCallback = LPH_NO_VIRTUALIZE(function(val)
		if typeof(val) == "Color3" or (typeof(val) == "string" and string.find(val, "#")) then
			SavedUiData("color", val)
			quintus:UpdateAccentColor(ParseColor(val))
		elseif typeof(val) == "number" then
			SavedUiData("size", val)
			if quintus.MainFrame then
				local val = ((val < 1) and 1) or val
				local real_val = ((val - 1) / 100) + 1
				quintus.RealSize = UDim2.new(0, (quintus.SizeX * real_val), 0, (quintus.SizeY * real_val))
				quintus.MainFrame.Size = quintus.RealSize
			end
		elseif typeof(val) == "boolean" then
			SavedUiData("motion", val)
			quintus:UpdateMotion(val)
		elseif typeof(val) == "table" then
			SavedUiData("tablabel", val[1])
			quintus.ShowTabLabel = val[1]
			quintus:UpdateShowTabLabel()
		elseif typeof(val) == "string" and string.find(val, "!!!") then
			SavedUiData("watermark", loadstring("return " .. string.gsub(val, "!!!", ""))())
			quintus.WatermarkShow = loadstring("return not " .. string.gsub(val, "!!!", ""))()
			if not(quintus.isPremium) then quintus.WatermarkShow = true end
			GlobalWatermark.Enabled = quintus.WatermarkShow
			task.delay(0.5, function() GlobalWatermark.Enabled = quintus.WatermarkShow end)
		elseif typeof(val) == "string" and string.find(val, "font_") then
			SavedUiData("font", val)
			quintus:UpdateFont(string.gsub(val, "font_", ""))
		else 
			SavedUiData("key", val)
			quintus.Keybind = val;
		end
	end)

	local meKey = Section:AddKeybind(nil,{
		Title = "Menu Keybind",
		Default = current.key,
		Blacklist = {
			"MouseLeft",
			'MouseRight'
		},
		Callback = FullCallback,
	});quintus.AddGlobalFlags(meKey)

	local meColor = Section:AddColorPicker(nil,{
		Title = "Accent Color",
		Default = current.color,
		Callback = FullCallback;
	});quintus.AddGlobalFlags(meColor)

	local meMotion = Section:AddToggle(nil,{
		Title = "Reduced Motion",
		Default = current.motion,
		Callback = FullCallback;
	});quintus.AddGlobalFlags(meMotion)

	local meTLabel = Section:AddToggle(nil,{
		Title = "Show Tab Infomation",
		Default = current.tablabel,
		Callback = function(cc)
			FullCallback({cc})
		end;
	});quintus.AddGlobalFlags(meTLabel)

	local meSize = Section:AddSlider(nil, {
        Title = "UI Size",
        Min = 1,
        Max = 50,
        Default = current.size,
        Rounding = 0,
        Type = "x",
		Callback = FullCallback;
    });quintus.AddGlobalFlags(meSize)

	local meWatermark = {SetValue = function() end}
	if quintus.isPremium then
		meWatermark = Section:AddToggle(nil,{
			Title = "Hide Watermark",
			Default = current.watermark,
			Callback = function(cc)
				FullCallback("!!!" .. tostring(cc))
			end;
		});quintus.AddGlobalFlags(meWatermark)
	end

	local meFont = Section:AddDropdown(nil, {
		Title = "Select Font",
		Values = (function()
			local real_font = {"Gotham"}
			for i, v in pairs(quintus.AllFont) do
				if not(i == "Gotham") then
					table.insert(real_font, i)
				end
			end

			return real_font
		end)(),
		Default = current.font,
		Multi = false,
		Callback = function(cc)
			FullCallback("font_" .. tostring(cc))
		end;
	});quintus.AddGlobalFlags(meFont)

    pcall(function()
        for i, value in pairs(current) do
			if i == "tablabel" then value = {value} end
			if i == "watermark" then value = "!!!" .. tostring(value) end
			if i == "font" then value = "font_" .. tostring(value) end
            FullCallback(value)
        end
    end)

    quintus.AddGlobalFlags(Section:AddButton(
		"Reset UI Setting",
		LPH_NO_VIRTUALIZE(function()
			pcall(function()
                meKey:SetValue("Insert")
                meColor:SetValue(Color3.fromRGB(0, 255, 132))
				meMotion:SetValue(false)
				meTLabel:SetValue(false)
				meSize:SetValue(1)
				meWatermark:SetValue(false)
				meFont:SetValue("Gotham")

				GlobalNotify.new({
					Icon = "speech-bubble-exclamation-bold",
					Title = "Reseted!",
					Description = "Your UI setting has been reseted!",
					Duration = 6,
				})
			end)
		end), true
	))

	local StartDialog = false
    quintus.AddGlobalFlags(Section:AddButton("Unload Script", function()
        if not StartDialog then
            StartDialog = true
            GlobalNotify.new({
                Icon = "triangle-exclamation-bold",
                Title = "Are you sure to unload the script?",
                Description = "If you continue this, All of your\nfeatures will be disabled.",
                Dialog = true,
                Buttons = {
                    {
                        Title = "Continue",
                        Callback = function()
                            quintus:Stop()
                            getgenv().run_time = nil
                        end,
                    },
                    {
                        Title = "Cancel",
                        Callback = function()
                            StartDialog = false
                        end,
                    }
                }
            })
        end
    end, true))
end

local getName = function()
    local a = request({
        Url = "https://randomuser.me/api/?nat=us",
        Method = "GET"
    })

    if a.Success and a.Body then
        local b = HttpService:JSONDecode(a.Body)
        if b.results and b.results[1] and b.results[1].name then
            return b.results[1].name.first .. "-" .. b.results[1].name.last
        end
    end

    return nil
end

function quintus:CreateServerList(Window)
	local allCurrentServer = {}
	local thisTab = Window:AddTab({
        Icon = "chart-three-vertical-bars-bold",
        Title = "Servers",
        Mode = "Full"
    });

	local ServerSettingSection = thisTab:AddSection({
        Title = "Configuration",
        Position = "Left",
    })

    local ServerControlSection = thisTab:AddSection({
        Title = "Control",
        Position = "Right",
    })

	local refreshDelay = ServerSettingSection:AddSlider("SERVER_refreshdelay", {
        Title = "Server Refresh Delay",
        Min = 20,
        Max = 60,
        Default = 25,
        Rounding = 0,
        Type = "sec",
    });quintus.AddGlobalFlags(refreshDelay)

	local searchServer = ""
	quintus.AddGlobalFlags(ServerSettingSection:AddTextbox("SERVER_searchserver",{
		Title = "Search Server",
		---Default = "Hello, World",
		Placeholder = "Find something?",
		Numeric = false,
		Callback = function(val)
			searchServer = val
		end
	}))
	local maxServer = ServerControlSection:AddSlider("SERVER_maxserver", {
        Title = "Maximum of Servers",
        Min = 5,
        Max = 100,
        Default = 100,
        Rounding = 0,
        Type = "x",
    });quintus.AddGlobalFlags(maxServer)


	local serverFeature = {}
	function serverFeature:ShareServer(serverName, serverDescription, image)
		local serverName = serverName or getName() or ("Unknown #" .. tostring(math.random(10000, 99999)))
		local serverDescription = serverDescription or "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris et maximus urna."
		local image = image or nil
		local limit = limit or 100

		local fulldata = HttpService:JSONEncode({image = image, data = serverDescription})
		local data = request({
    		Url = "https://works.getalchemy.net/api/server-feed",
			Method = "POST",
			Headers = {
				["Content-Type"] = "application/json",
				["Authorization"] = hi,
			},
    		Body = HttpService:JSONEncode({ ["placeid"] = tostring(game.PlaceId), ["jobid"] = tostring(game.JobId), ["server_name"] = serverName, ["server_data"] = fulldata }),
		})

		if data.Success and data.Body then
			local body = HttpService:JSONDecode(data.Body)
			return body.success or false
		end

		return false
	end

	function serverFeature:GetServer(limit)
		local limit = limit or 100
		local data = request({
			Url = "https://works.getalchemy.net/api/server-feed?placeid=" .. tostring(game.PlaceId) .. "&limit=" .. tostring(limit),
			Method = "GET",
			Headers = {
				["Content-Type"] = "application/json",
				["Authorization"] = hi,
			},
		})

		if data.Success and data.Body then
			local body = HttpService:JSONDecode(data.Body)
			if body.success and body.servers then
				return body.servers
			end
		end

		return {}
	end

	local serverListAdj = 1
	function serverFeature:AddServer(ServerName, ServerDescription, JobId, ServerImage)
		if not isfolder("alchemy") then
			makefolder("alchemy")
		end

		if not isfolder("alchemy/assetcollecter") then
			makefolder("alchemy/assetcollecter")
		end

		serverListAdj = (serverListAdj == 2 and 1) or 2
		local saved = thisTab:AddSection({
			Title = "Server: "..ServerName,
			Position = (serverListAdj == 1 and "Right"),
		})

		if ServerImage then
			if string.find(ServerImage, "http") then
				local fileimage = "alchemy/assetcollecter/" .. quintus.Base64Encode(ServerImage) .. "_00.png"
				if isfile(fileimage) then
					ServerImage = getcustomasset(fileimage)
				else
					writefile(fileimage, game:HttpGet(ServerImage))
					ServerImage = getcustomasset(fileimage)
				end
			end

			saved:AddImage(ServerImage, 180)
		end
		saved:AddLabel(ServerDescription, true);

		saved:AddButton(
			"Join Server",
			LPH_NO_VIRTUALIZE(function()
				TeleportService:TeleportToPlaceInstance(game.PlaceId, JobId, LocalPlayer)
			end), true
		)

		table.insert(allCurrentServer, {server = saved, name = ServerName, description = ServerDescription})
	end

	serverFeature.Started = false
	serverFeature.Refresh = LPH_NO_VIRTUALIZE(function(num)
		serverListAdj = 1
		if not(serverFeature.Started) then return end
		pcall(function()
			for i, v in pairs(allCurrentServer) do
				print(v.server.Remove())
			end

			table.clear(allCurrentServer)

			local serverslists = serverFeature:GetServer(num)
			for i, v in pairs(serverslists) do
				if not(v.jobid == game.JobId) then
					local insetData = HttpService:JSONDecode(v.server_data)
					serverFeature:AddServer(v.server_name, insetData.data, v.jobid, insetData.image)
				end
			end
		end)
	end)

	local lastRefresh = tick() + 5
	local refreshbutton = {SetText = function() end}
	refreshbutton = quintus.AddGlobalFlags(ServerControlSection:AddButton("Start Find Server", function()
		if lastRefresh > tick() then return end
		lastRefresh = tick() + 5

		GlobalNotify.new({
			Icon = "stacked-squares-arrow-down-left-bold",
			Title = (serverFeature.Started and "Refreshed!" or "Finding Server for you!"),
			Description = "Enjoy server list feature :>",
			Duration = 6,
		})

		serverFeature.Started = true
		refreshbutton:SetText("Refresh Server")
		
		local maxServ = maxServer:GetValue() or 100
		serverFeature.Refresh(maxServ)
	end, true))

	task.spawn(function()
		task.wait(3)
		repeat
			task.wait()
			xpcall(function()
				local delatWait = refreshDelay:GetValue() or 25
				local maxServ = maxServer:GetValue() or 100
				if delatWait and maxServ then
					task.wait(delatWait)
					serverFeature.Refresh(maxServ)
				end
			end, warn)
		until quintus == nil or quintus.Stopped
	end)

	lastSearch = ""
	task.spawn(function()
		repeat
			task.wait()
			xpcall(function()
				local currentSearch = searchServer or ""
				if currentSearch and not(lastSearch == currentSearch) then
					lastSearch = currentSearch
					if lastSearch == "" or lastSearch == " " then
						for i, v in pairs(allCurrentServer) do
							v.server.SetVisible(true)
						end
					else
						for i, v in pairs(allCurrentServer) do
							if string.find(v.description:lower(), lastSearch:lower()) or string.find(v.name:lower(), lastSearch:lower()) then
								v.server.SetVisible(true)
							else
								v.server.SetVisible(false)
							end
						end
					end
				end
			end, warn)
		until quintus == nil or quintus.Stopped
	end)
	
	return serverFeature
end

function quintus:CreatePlugin(Window)
	if not isfolder("alchemy") then
		makefolder("alchemy")
	end

	if not isfolder("alchemy/plugins") then
		makefolder("alchemy/plugins")
	end

	if not isfile("alchemy/plugins/!READTHIS.txt") then
		writefile("alchemy/plugins/!READTHIS.txt", "You can import any plugins you want into this folder\nThe Plugin System only support \".lua\", \".luau\", and \".txt\" files\n\nFiles that contain \"!\" (Exclamation Mark) in their name will not be read by the Plugin System.\nPlugins must return a <table> that contains \"name\", \"support_games\", \"author\", and \"launch\".\nAnd \"launch\" as a function must return 200 as a status that the Plugin System will\ncheck that the plugin import is successful in the main script.")
	end

	local allPlugin = {}
	for i, v in pairs(listfiles("alchemy/plugins")) do
		if string.find(v, ".lua") or string.find(v, ".luau") or string.find(v, ".txt") then
			if not string.find(v, "!") then
				table.insert(allPlugin, string.gsub(v, "\\", "/"))
			end
		end
	end

	local mode = "Normal"
	if #allPlugin == 0 then
		return nil
	elseif #allPlugin == 1 then
		mode = "Full"
	end
	
	local thisTab = Window:AddTab({
        Icon = "memory-card-bold",
        Title = "Plugins",
        Mode = mode
    });

	if mode == "Full" then
		xpcall(function()
			local read = loadstring(readfile(allPlugin[1]))()
			if typeof(read) == "table" and read.name and read.author
			and (read.support_games and typeof(read.support_games) == "table")
			and (read.launch and typeof(read.launch) == "function")
			and (#read.support_games == 0 or (table.find(read.support_games, game.GameId))) then
				local plugName = string.gsub(allPlugin[1], "alchemy/plugins/", "")
				local pluginInfo = thisTab:AddSection({
					Title = "Plugin",
					Position = "Left",
				})

				pluginInfo:AddLabel("Name: " .. read.name .. "\nFile: " .. plugName .. "\n Author: " .. read.author)

				local result = read.launch({
					id = string.gsub(plugName, ".", "_") .. "_",
					Tab = thisTab,
					Notify = GlobalNotify,
				})

				if result and result == 200 then
					GlobalNotify.new({
						Icon = "memory-card-bold",
						Title = "Import Plugin Successful!",
						Description = "Locate: " .. plugName,
						Duration = 6,
					})
				else
					GlobalNotify.new({
						Icon = "memory-card-bold",
						Title = "Import Plugin Failed",
						Description = "Locate: " .. plugName,
						Duration = 6,
					})
				end
			end
		end, warn)
	else
		for i_plug, v_plug in pairs(allPlugin) do
			xpcall(function()
				local read = loadstring(readfile(v_plug))()
				if typeof(read) == "table" and read.name and read.author
				and (read.support_games and typeof(read.support_games) == "table")
				and (read.launch and typeof(read.launch) == "function")
				and (#read.support_games == 0 or (table.find(read.support_games, game.GameId) or table.find(read.support_games, 0))) then
					local plugName = string.gsub(v_plug, "alchemy/plugins/", "")
					local privateTab = thisTab:AddInnerTab({
						Title = read.name,
						Content = read.author,
					})

					local result = read.launch({
						id = string.gsub(plugName, ".", "_") .. "_",
						Tab = privateTab,
						Notify = GlobalNotify,
					})

					if result and result == 200 then
						GlobalNotify.new({
							Icon = "memory-card-bold",
							Title = "Import Plugin Successful!",
							Description = "Locate: " .. plugName,
							Duration = 6,
						})
					else
						GlobalNotify.new({
							Icon = "memory-card-bold",
							Title = "Import Plugin Failed",
							Description = "Locate: " .. plugName,
							Duration = 6,
						})
					end
				end
			end, warn)
		end
	end
	
	return pluginSystem
end

function quintus:Notification() return GlobalNotify end

quintus.colored = function(func, message , color)
    local codeName = tostring(tostring(os.clock()))
    fullmessage = codeName .. " string: \n" .. message

    game.DescendantAdded:Connect(function(descendant)
        if descendant.ClassName == "TextLabel" then
            if string.find(descendant.Text, codeName) then
                descendant.RichText = true
                descendant.Text = string.format("<font color='rgb(%d, %d, %d)'>%s</font>", color[1], color[2], color[3], message)
            end
        end
    end)

    func(fullmessage)
end

if quintus.IsMobile then
	quintus.colored(print, [[

QUINTUS USER-INTERFACE

This was made by Alchemy Team ( discord.gg/alchemyhub )
Modification of the script, including attempting to 
bypass or crack the script for any reason is not allowed.

Copyright © 2023-2026 Alchemy Hub. All rights reserved

]], {0, 255, 132})
else
	quintus.colored(print, [[

                                                                                                    
                             ##                                   ##                                
                             ###                                 ####                               
                             #  ##               ##             ######                              
                            ##   ##             ####          ########                              
                            ##   #*##          ######        ##########                             
                           ##    #*###        ########       ###**#####                             
                           ##    #**##       ###########     ++++++#####                            
                           ##     #***## ########**######     ++++++#####                           
                          ##     ** ***########******#####      ++***####                           
                          ##    **  ****#####*********#####     ##*++*####                          
                          ##    **   *****##************####   ##++++++****                         
                          **     **  ************* *****##### ####*+++++++                          
                           **      ** ***********   *****#####** ### +++                            
                            #**   **************     *****#####*** ##*                              
                             #** ******##*****##      *****######*****                              
                               *****####******####    ******######**    **                          
                           ####* ######******########  ******######     **#                         
                          ############***********###### ******######    ***  ##                     
                         ####***#####****** ***+++#######******#######  ***#####                    
                       #### ****####*******##++===+*######******####### ++*#***#                    
                      ####   +#####*******#####+====+######******####### +*#*+*##                   
                     ## #  #######*******####### +====+#####******#######**  *+*#                   
                     #### #######*******++++*#### ++===++###*******#######    **#                   
                      ##***+####*******   ++++*#####++====+##*******#######    **#                  
                  #####***+####*******     +++++*######-====+#*******#######    **                  
                   ###***####*+=+****       +++++++++++      =+***++=+*#######   #                  
                    **#####*+=====+*          ++++++=           *+=====+*######                     
                    #**##*+=====++             ++++=              ++=====+*#####                    
                   ####*+===+++                  ++                  +++===+*####                   
                  ###*+==++=                                            ++===++###                  
                 ##*+=++                                                    =+=+*##                 
               ##*++=                                                          +++*##               
               +++                                                                ++*#              
                                                                                                     

                                      QUINTUS USER-INTERFACE

                      This was made by Alchemy Team ( discord.gg/alchemyhub )
                        Modification of the script, including attempting to 
                     bypass or crack the script for any reason is not allowed.

                      Copyright © 2023-2026 Alchemy Hub. All rights reserved.

]], {0, 255, 132})
end

return quintus
