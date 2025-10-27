program main

    implicit none

    character(1560) :: title, md_name, md_example, md_desc 
    character(150)  :: api_name
    character(1500) :: api_example
    character(1500) :: api_desc

    title = "## api specification document"

    !write title in md file 
    open(unit=10, file="api-specification-document.md", status="replace", action="write")
    write(10, '(A)') title
    write(10, '(A)')

    do
        print *, "Input api_name"
        read (*, '(A)') api_name

        if (api_name == "/exit") then
            exit 
        end if

        md_name = "## FUNCTION | " // api_name
        !print *, md_name
        write(10, '(A)') md_name

        print *, "Success"

        print *, "Input this api's example"
        read (*, '(A)') api_example
      
        md_example = "```" // char(10) // api_example // char(10) // "```"
        write(10, '(A)') md_example
        write(10, '(A)')

        print *, "Success"
    
        print *, "Input this api's description"
        read (*, '(A)') api_desc

        md_desc = "- Description" // char(10) // api_desc

        write(10, '(A)') md_desc
        write(10, '(A)')

        print *, "Success"
    end do

    close(10)

end program