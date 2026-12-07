SHIVPRATAP GRAPHICS — वेबसाइट + Admin Panel

या ZIP मध्ये:
1) index.html — ग्राहकांसाठी मुख्य वेबसाइट
2) admin.html — Username/Password Admin Panel
3) supabase_setup.sql — Database आणि सुरक्षा सेटिंग
4) README_MR.txt — संपूर्ण सेटअप सूचना

महत्त्वाचे: या फाईल्स तयार आहेत; पण Supabase project जोडून GitHub Pages वर प्रकाशित करेपर्यंत वेबसाइटचे online admin व्यवस्थापन सुरू होणार नाही.

A) Supabase Database
1. https://supabase.com/ येथे account तयार करून New project करा.
2. Project Dashboard > SQL Editor > New query उघडा.
3. supabase_setup.sql मधील पूर्ण SQL कॉपी करून Run करा.
4. Project Settings > API येथे Project URL आणि anon/publishable key कॉपी करा.
5. Authentication > Users > Add user मधून तुमच्या नियंत्रणातील ईमेल आणि मजबूत Password वापरून Admin user तयार करा.
6. त्या user चा UUID/ID कॉपी करा.
7. SQL Editor मध्ये हे चालवा (दोन्ही मूल्ये स्वतः बदला):
   insert into public.admin_users(user_id,username)
   values ('AUTH-USER-UUID','YOUR-USERNAME');
8. Authentication settings मध्ये public sign-ups बंद करा. Admin साठी वापरलेला ईमेल व Password सुरक्षित ठेवा.

B) HTML फाईल जोडणे
index.html आणि admin.html या दोन्ही फाईलमध्ये खालील दोन मजकूर शोधून स्वतःच्या project तपशीलांनी बदला:
PASTE_YOUR_SUPABASE_PROJECT_URL
PASTE_YOUR_SUPABASE_ANON_KEY
फक्त Project URL आणि anon/publishable key वापरा. service_role किंवा secret key कधीही HTML मध्ये ठेवू नका.

C) GitHub Pages वर Publish
1. https://github.com/ वर account तयार करा.
2. New repository: shivpratap-graphics (Public).
3. index.html आणि admin.html upload करा. supabase_setup.sql व README_MR.txt सुद्धा ठेवू शकता.
4. Repository > Settings > Pages > Deploy from a branch > main > /(root) > Save.
5. मुख्य वेबसाइट: https://YOUR-GITHUB-USERNAME.github.io/shivpratap-graphics/
6. Admin Panel: https://YOUR-GITHUB-USERNAME.github.io/shivpratap-graphics/admin.html

D) नवीन फॉर्म Add करणे
1. /admin.html उघडा.
2. तुमचा username आणि Supabase Auth user साठी तयार केलेला Password टाकून Login करा.
3. आधी Category तयार करा.
4. फॉर्मचे नाव, अधिकृत URL, सुरू होण्याची आणि शेवटची तारीख, कागदपत्रे, status भरा.
5. "नवीन फॉर्मची सूचना" निवडलेले ठेवल्यास मुख्य वेबसाइटवर सूचना दिसेल.
6. Add Form / Link दाबा. नंतर Edit किंवा Delete करता येईल.

Status माहिती: वेबसाइट अंतिम तारीख संपल्यास Closed, अंतिम तारखेला 7 दिवस किंवा कमी राहिल्यास Last Date जवळ, अन्यथा New/Open दाखवते. Admin मधील status field नोंद म्हणून सेव्ह होतो. तारखा नेहमी अधिकृत पोर्टलवरून पडताळा.

सुरक्षा: Password HTML मध्ये किंवा सार्वजनिक ठिकाणी ठेवलेला नाही. Database वर Row Level Security वापरले आहे. कोणालाही service_role/secret key देऊ नका. Government portal वर अर्ज करण्यासाठी आवश्यक परवानगी/ऑपरेटर नोंदणी स्वतंत्रपणे आवश्यक असू शकते.
