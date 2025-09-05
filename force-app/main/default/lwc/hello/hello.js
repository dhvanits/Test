import { LightningElement, track } from 'lwc';


export default class Hello extends LightningElement {
    @track searchKey = '';
    @track contacts = [];

    // Handle input change
    handleChange(event) {
        this.searchKey = event.target.value;

        // Call Apex method imperatively
        searchContacts({ searchKey: this.searchKey })
            .then((result) => {
                this.contacts = result;
            })
            .catch((error) => {
                this.contacts = [];
                console.error('Error:', error);
            });
    }
}

