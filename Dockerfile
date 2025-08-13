# DOCKER-VERSION 1.1.0

#inherit from the base container, which have all the needed script to launch tasks
ARG   VERSION=latest
FROM  ingi/inginious-c-base:${VERSION}

LABEL org.inginious.grading.name="judge-demo"

LABEL org.inginious.variable.utilityCode='{"value": "", "description": "The part of the code that is defined before the method the student should complete. This is useful if you need to write an inner class or a function that must be used by the student."}'
LABEL org.inginious.variable.functionName='{"value": "print_hello", "description": "The name of the function the student should complete."}'
LABEL org.inginious.variable.parameters='{"value": "", "description": "The names of all the parameters separated by a comma. Example : list, index"}'
LABEL org.inginious.variable.codeMethodBefore='{"value": "message=\"\"", "description": "The part of code before just before the code of the student. This can be use to initialize variables or for the setup of the code of the student."}'
LABEL org.inginious.variable.codeMethodAfter='{"value": "return message", "description": "The part of code before just after the code of the student. This can be use to return a variable from the function where the student had to"}'
LABEL org.inginious.variable.templateName='{"value": "template.py", "description": "The template to use in the exercise."}'

COPY run /course/run
COPY student_code.py /course/student_code.py
COPY runfile /course/runfile
