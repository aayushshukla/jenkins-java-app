pipeline
{
  agent any 
  {
     stages
       {
         stage("Checkout"){
           steps {
                   echo "Downloading the  resources from github "
                   checkout scm
               }
         } 
           stage("Check java"){
           steps {
                   sh "java --version"
                   sh  "javac --version"
               }
         }
          stage("Compile java code"){
           steps {
                   echo " Compiling java  hello app"
                   sh  "javac Hello.java"
               }
         }

          stage("run java code"){
           steps {
                   echo " Executing java  hello app"
                   sh  "java Hello"
               }
           }
         
       }
  }

}
