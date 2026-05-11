## الترتيب : الملف عندي بعد كده الصوره بتاعت دوكر بعد كده كونتينر

## اول حاجه اعمل فايل اسمه Dockerfile وجواه بكتب
<!-- version node -->
FROM node : 18
<!-- الفايل الي دوكر هيعمله اسمه ايه -->
WORKDIR /اي اسم 
<!-- هياخد انهي ملفات من عندي + اسم الفايل الي دوكر هيعمله الي عملته فوقه ده -->
COPY . والاسم الي عملته فوق 
<!--   عشان انزل ال npm علي دوكر  -->
RUN npm install
<!-- عشان ارن المشروع بتاعي وقبلها لازم اعمل في scripts في ال start npm اسم الفايل  -->
CMD npm start
<!-- عشان بس اعرف اي حد انا شغال علي port كام مش اكتر  -->
EXPOSE 3000

## انزل برنامج دوكر عندي علي اللاب واتاأكد ان ال verzulization عندي في task manger تكون enable 
## واعمل ملف .dockerignore لو في ملفات مش عايزها تترفع مع دوكر 
## وانزل الاكستنشن علي vscode

 

 -----------------------------------------------------------------------------------------------------
  
<!-- عشان اخرج ال image بتاع دوكر  -->
## to build 
- docker build -t demo .
## to run container from img
<!-- -p 3000:3000 ده بكتبه عشان اشغل ال port بتاع الدوكر عندي الجهاز -->
- docker run --name contName -p 3000:3000 imgName
## to remover all containers 
- docker rm $(docker ps -a)
## to remover image 
- docker rmi name -f
## to remover container 
- docker rm id

<!-- عشان اخلي اي تغير بعمله في الفايل بتاعي يسمع في دوكر علطول من غير ما اقعد اعمل واحدجديد وارفع  -->
## to async
docker run -p:3000:3000  -v "$(pwd):/App" -v /App/node_modules demo2

## عشان اعرف كل ال contaiers الي عندي 
docker ps
