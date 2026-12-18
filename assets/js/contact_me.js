/** Entrypoint for the code */
window.onload = () => {
    let contactForm = document.getElementById('contactForm')
    if (typeof(contactForm) != 'undefined' && contactForm != null) {
        setAPIRequestEvent(contactForm)
    }
}

/** function that overrides the form event handling for contact form 
 * @param {HTMLElement} contactForm dom element for the form to be handled
 */
const setAPIRequestEvent = (contactForm) => {
    contactForm.addEventListener('submit', (event) => {
        event.preventDefault()
        let formdata = new FormData(contactForm)

    })

    contactForm.addEventListener('formdata', (event) => {
        let formData = event.formData
        var xhr = new XMLHttpRequest()
        xhr.open("POST", "https://myres.dev/api/contact_form")
            // console.log("sending form data: ")
        for (var pair of formData.entries()) {
            console.log(pair[0] + ', ' + pair[1]);
        }
        xhr.send(formData)

        xhr.onload = () => {
            if (xhr.status != 200) {
                alert(`response status not OK (status ${xhr.status})`)
            }
            let respJSON = JSON.parse(xhr.responseText)
            console.log({ respJSON })
            if (respJSON.code != 200) {
                alert(`error trying to send message: ${respJSON.message}`)
            }
            window.location = "/"
        }

        xhr.onerror = () => {
            alert("failed when sending message. check console for error")
        }
        contactForm.reset()
    })
}