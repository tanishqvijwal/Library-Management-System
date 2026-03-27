function confirmAction(message)
{
    return confirm(message || 'Are you sure you want to perform this action?');
}
function validateForm(formId)
{
    const form = document.getElementById(formId);
    const inputs = form.querySelectorAll('input[required], select[required]');
    for (let input of inputs)
    {
        if (!input.value.trim())
        {
            alert(`Please fill in ${input.name || 'all required fields'}`);
            input.focus();
            return false;
        }
    }
    return true;
}
function searchBooks()
{
    const searchTerm = document.getElementById('searchInput').value;
    const xhr = new XMLHttpRequest();
    xhr.open('GET', `../user/searchBooks?search=${encodeURIComponent(searchTerm)}`, true);
    xhr.onload = function()
    {
        if (this.status === 200)
        {
            document.getElementById('searchResults').innerHTML = this.responseText;
        }
    };
    xhr.send();
}
function checkAvailability(bookId)
{
    const xhr = new XMLHttpRequest();
    xhr.open('GET', `../api/checkAvailability?bookId=${bookId}`, true);
    xhr.onload = function()
    {
        if (this.status === 200)
        {
            const response = JSON.parse(this.responseText);
            const statusElement = document.getElementById(`bookStatus-${bookId}`);
            if (response.available)
            {
                statusElement.innerHTML = '<span class="badge badge-success">Available</span>';
            }
            else
            {
                statusElement.innerHTML = '<span class="badge badge-danger">Not Available</span>';
            }
        }
    };
    xhr.send();
}
function calculateFine(dueDate)
{
    const today = new Date();
    const due = new Date(dueDate);
    if (today > due)
    {
        const diffTime = Math.abs(today - due);
        const diffDays = Math.ceil(diffTime / (1000 * 60 * 60 * 24));
        const finePerDay = 5; // Default fine per day
        return diffDays * finePerDay;
    }
    return 0;
}
function printReport()
{
    window.print();
}
function exportToCSV(tableId, filename)
{
    const table = document.getElementById(tableId);
    const rows = table.querySelectorAll('tr');
    let csv = [];
    for (let row of rows)
    {
        const cells = row.querySelectorAll('th, td');
        const rowData = [];
        for (let cell of cells)
        {
            rowData.push('"' + cell.innerText + '"');
        }
        csv.push(rowData.join(','));
    }
    const blob = new Blob([csv.join('\n')], { type: 'text/csv' });
    const url = window.URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = filename || 'report.csv';
    a.click();
    window.URL.revokeObjectURL(url);
}
function filterTable(inputId, tableId)
{
    const input = document.getElementById(inputId);
    const filter = input.value.toUpperCase();
    const table = document.getElementById(tableId);
    const tr = table.getElementsByTagName('tr');
    for (let i = 1; i < tr.length; i++)
    {
        const td = tr[i].getElementsByTagName('td')[0];
        if (td)
        {
            const txtValue = td.textContent || td.innerText;
            if (txtValue.toUpperCase().indexOf(filter) > -1)
            {
                tr[i].style.display = '';
            }
            else
            {
                tr[i].style.display = 'none';
            }
        }
    }
}
function checkNotifications()
{
    setInterval(() => {
        const xhr = new XMLHttpRequest();
        xhr.open('GET', '../api/checkNotifications', true);
        xhr.onload = function() {
            if (this.status === 200) {
                const notifications = JSON.parse(this.responseText);
                updateNotificationBadge(notifications.count);
            }
        };
        xhr.send();
    }, 30000);
}
function updateNotificationBadge(count)
{
    const badge = document.getElementById('notificationBadge');
    if (badge)
    {
        if (count > 0)
        {
            badge.textContent = count;
            badge.style.display = 'inline-block';
        }
        else
        {
            badge.style.display = 'none';
        }
    }
}
document.addEventListener('DOMContentLoaded', function()
{
    const alerts = document.querySelectorAll('.alert');
    alerts.forEach(alert => {
        setTimeout(() => {
            alert.style.opacity = '0';
            setTimeout(() => alert.remove(), 300);
        }, 5000);
    });
    const currentLocation = window.location.pathname;
    const navLinks = document.querySelectorAll('.nav-links a');
    navLinks.forEach(link => {
        if (link.getAttribute('href') === currentLocation.split('/').pop())
        {
            link.classList.add('active');
        }
    });
});